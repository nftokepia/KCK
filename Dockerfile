# Dockerfile نهایی و کامل شده
FROM python:3.10-slim-bullseye
ENV PYTHONUNBUFFERED=1 DEBIAN_FRONTEND=noninteractive

# نصب تمام وابستگی‌های سیستمی
RUN apt-get update -y && apt-get install -y --no-install-recommends \
    build-essential python3-dev libxml2-dev libxslt1-dev zlib1g-dev \
    libsasl2-dev libldap2-dev libssl-dev libjpeg-dev liblcms2-dev \
    libblas-dev libatlas-base-dev libpq-dev git curl xz-utils \
    wkhtmltopdf libxrender1 fontconfig \
    # ✨ این پکیج کلیدی را دوباره اضافه می‌کنیم ✨
    postgresql-client \
  && rm -rf /var/lib/apt/lists/*

# نصب نیازمندی‌های پایتونی
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --upgrade pip wheel setuptools \
 && pip install --no-cache-dir --no-build-isolation -r /tmp/requirements.txt

# یک کاربر غیر-root برای امنیت و جلوگیری از مشکلات دسترسی ایجاد می‌کنیم
RUN useradd -mU -d /home/odoo odoo
WORKDIR /home/odoo
# تغییر مالکیت پوشه خانه به کاربر odoo تا بتواند در آن بنویسد
RUN chown -R odoo:odoo /home/odoo

# با کاربر odoo ادامه می‌دهیم
USER odoo

# پورت‌ها را باز می‌کنیم
EXPOSE 8069

# دستور پیش‌فرض را خالی می‌گذاریم تا از docker-compose کنترل شود
CMD ["echo", "Please provide a command using docker-compose"]