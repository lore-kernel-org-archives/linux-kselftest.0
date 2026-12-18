Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609992;
	b=yvycnKZHHAPogj115XMYusb2ccotRxNshv++Z7EWNUOVkHNT9bbpRiE0O5bQreTM1d8N
	 O1qzutr5k/lGYUQtlTEbiVieztXaFRcZKN24zcOrKg4mPyNXAkQsnaxwW7cKRihuq4JaD
	 KzX4INShjy2Z2NVao6ozP4tYu5u/1rAmnGorD5o8q1ykScBX/S6XDF5vBnALNJYgkp3Yh
	 hzyQlmdZlUWcD6e/Z6HLOyNF5cMJwMFjGEXPuS2ZLKbDah+1ulPmR5Ss7stnDMsPrIKKh
	 BVWPcPfxT089jyaU/8uGKMPXCEMTduUgkKXRvUUdwukA+Bh8S5XABnEkCKvGabs+2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
	b=aSTY1M6TwoUj/BjCmpUmLmWd4Y2pP43NoNjiqfoT8ErUvKhjaHIw/e/2SVI2DjMc5A95
	 mdCmtRaauTyEenvR9ls0uSIPB2HZ8WKyqGSZjQre2aR5Nbpu42tGvAnOAf5c954oQse3z
	 Ycy4bLN9brDwNzTvjcKujShlw/KL1H4F07QYzvzchCtZ93xwETstIsh/xnL6DEP8U7HBF
	 cayN0jv7P44Fb3HnY7kqxk03Bqhrokvfsy1oMgzQ6b7L4/2NzmxUoQmRaHGrVhDZAMWTQ
	 0z/CeRbdoH2xOceCU2tbzIZu4Km18Y2d6lr6yc78aauigsrwUo2r64+AdHmXWX1MLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClrpBl+s;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F765606A33E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 16:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F765606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClrpBl+s
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso3335ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609991; x=1798214791; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
        b=ClrpBl+s5L39BohkuHdgrbnRc+/jx7gebsBwiaqomL5oJZSo9KxiaHJ/ADw/qCi12C
         yffzLVYcrCV81sr/SxnANhjjtMTCYQbn90tO51O0Xak7hpzIyttw/P5+vsV3ueE54yKx
         74s0nTNZV2yZNKQEArBTc0apwDFlAJAPYq6lWG+sHtMaC9lsa4Y1+vadirUlnosVm3U4
         mVzcDhZB33dyfqEh7SPF56SkHIVNWTJztZVAI9XHIZLB2RnozdcqDLlJ6usnsYHvnF+o
         Ugy2MgXbu/Hf/CDIY2UcQuX3BZIqBkySy3zygIcvFiQnvNARr9/eSLXdmcp1Sa78KON3
         5CiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609991; x=1798214791;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
        b=lZ28b0DUdogB4qozn3rw7NLdBMvbIalv5NB//rJxTMVD7+lSwnBPzh1BNtjlEc0/im
         ocMo6eIFFis/J84+umXikhQTn+bffE+JVDCM+lbhuzLaFPdEA1BwkvpS5f3Ec5kbIUyo
         jbAcu23Ih1o2LcayxKwE4Zszh8y8NXG6RAAndhEP65k7blMiedlJe76/Q1EntJ/pkUlS
         bxmNU0iKFWJ4OFsQUbKmNmt0KrmoqEptyX0w8na2L4RzwCWH3TR5HimWlHrctWXtUQLS
         uB/ey6lmJ1tkSy6aI0MO89hIKyEke5KKR48N/WnXImwMgGwYduFYTWUj/Fk9iK0Br/y4
         Oj5Q==
X-Forwarded-Encrypted: i=1; AL+hErEEpr+9b+7GBuKd5WT1uhxOqcC4C66u8DfEm9Y4qR3b/7vqaPCAJ6UC+hbo11N1gBQtwF1wxk8DY41R9VHq+/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDzt6uVsXAPELmOrrtD8bhywXZxnbDfK0d8bA+bpDj/7RYnRYE
	i8AEhCkdJZ5fEJzledZPn2SAsrx0Scwm1WsSn7uPHLNoH9Ds2VDWzPRtwJJo4E4H1g==
X-Gm-Gg: AZFdTZcTNKWNgrFLJW07+Slzuez4vx1mmmqsbMBBn0bvvJsTeTNGQXhemgo5BT/IpU/
	NSUp7EE3CcWTnN00NZDB6BoxnbgFy9gGBnUTyEJqwKWmhuhTB89TIf2iEvEI7k+BzUZz08ysGul
	Iai24b6YGt6UZjEfmYn3IEF7JQpl6HlUON+2GA2w0H1ykkkQeyrBM+8bd0KNb3Gsg0HLbNrianC
	uDmQhfNiJsls4cSa1oPSS3laHgCUpHmOwGYFIcP7tJXzP5eNYHNScSLzmI7FmhD7upFOpIQfTrn
	7FtkbNFftQO5keOflbEFiaq9gsYqEfOxQ54YOZDxlrnZtIOQbjmzBboiRO/RGQevotik5+egHGA
	NWMJif26OtdF8QKuPJxiuQK8yKC4ISuZ3r2H1RugTXI6caQ4aNRFtcXJ2gnKfUCQY5YN6cedCzn
	2z+dXBMSayWY2R9ZvfdHU5pbkif0N1gfPU+YbiLeJ64D4V2SPeonmWlxfeg//ZwB+yVXA6vVZHo
	fvd/WKxQfW5owoa418SiSi32tgyFvx0M9T2Gv+EFIQ23wOBV8AFDQ6Jt0E1vEaLpnpkFARYRVvZ
	6CLzqeKCJ4p6d2GIzJIFmRYMvjCbgh9ulawdcfluNRJerBwo+LrqBvZmmoiK5XuQwjwNx5YC+Yh
	t5nNINc5qhamsUnyPzMzV3AkuNrcSW4Nnlw==
X-Received: by 2002:a17:903:22ce:b0:2f1:b8a0:2234 with SMTP id d9443c01a7336-2f56d05242fmr1658915ad.32.1797609989893;
        Fri, 18 Dec 2026 08:06:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a4b1ccsm212381a91.2.2026.12.18.08.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:06:29 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:21 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 10/18] selftests/liveupdate: Add a test driver for PCI
 Live Update
Message-ID: <ayVZ_dbknx19fCwd@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-11-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214182938.3188494-11-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:29PM +0000, David Matlack wrote:
> Add luo_pci_test_driver.ko, a test-only PCI driver that the PCI Live
> Update selftests use to preserve PCI devices. The driver has no ID
> table, so it only binds to devices whose driver_override is set to
> luo_pci_test_driver, and hands out a file for each of its devices
> through /dev/luo_pci_test_driver. Userspace can preserve these files in
> a Live Update session, and the driver's Live Update file handler then
> preserves, unpreserves, retrieves and finishes the device with the PCI
> Live Update APIs. Other than enabling the device and bus mastering, the
> driver leaves the device alone, so that tests can check how the PCI core
> treats it.
> 
> The driver lives in modules/, a directory for the kernel modules used
> by the Live Update selftests, which the selftests build through
> TEST_GEN_MODS_DIR.
> 
> Add the driver, and tools/testing/selftests/liveupdate/pci/ where its
> interface header lives, to the PCI LIVE UPDATE entry in MAINTAINERS.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Acked-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  MAINTAINERS                                   |   2 +
>  tools/testing/selftests/liveupdate/.gitignore |   3 +
>  tools/testing/selftests/liveupdate/Makefile   |   2 +
>  .../selftests/liveupdate/modules/Makefile     |  20 ++
>  .../liveupdate/modules/luo_pci_test_driver.c  | 278 ++++++++++++++++++
>  .../liveupdate/pci/luo_pci_test_driver.h      |  53 ++++
>  6 files changed, 358 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/modules/Makefile
>  create mode 100644 tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
>  create mode 100644 tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..6d4a175d1571 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -21643,6 +21643,8 @@ F:	drivers/pci/liveupdate.c
>  F:	drivers/pci/liveupdate.h
>  F:	include/linux/kho/abi/pci.h
>  F:	include/linux/pci_liveupdate.h
> +F:	tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> +F:	tools/testing/selftests/liveupdate/pci/
>  
>  PCI MSI DRIVER FOR ALTERA MSI IP
>  L:	linux-pci@vger.kernel.org
> diff --git a/tools/testing/selftests/liveupdate/.gitignore b/tools/testing/selftests/liveupdate/.gitignore
> index 47c670bf532b..9bf744e4f138 100644
> --- a/tools/testing/selftests/liveupdate/.gitignore
> +++ b/tools/testing/selftests/liveupdate/.gitignore
> @@ -9,3 +9,6 @@
>  !config
>  !config.*
>  !Makefile
> +
> +# Generated by kbuild when building modules/ in place
> +*.mod.c
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 98982cd236a4..82e7ea3f9314 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -16,6 +16,8 @@ TEST_GEN_PROGS_EXTENDED += luo_stress_files
>  
>  TEST_FILES += do_kexec.sh
>  
> +TEST_GEN_MODS_DIR := modules
> +
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> diff --git a/tools/testing/selftests/liveupdate/modules/Makefile b/tools/testing/selftests/liveupdate/modules/Makefile
> new file mode 100644
> index 000000000000..6efbbd21ecc5
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/Makefile
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Kernel modules used by the Live Update selftests.
> +
> +TESTMODS_DIR := $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
> +KDIR ?= /lib/modules/$(shell uname -r)/build
> +

I tend to agree with Sashiko here. 

Dev machines and CI builders usually run an older host distro kernel 
while building a newer kernel tree and its selftests. Because KDIR
defaults to /lib/modules/$(shell uname -r)/build & TEST_GEN_MODS_DIR is
set unconditionally, running `make -C tools/testing/selftests/liveupdate`
(or `make kselftest-all`) compiles against the host's booted kernel and
can fail because the host kernel doesn't have linux/pci_liveupdate.h.

It also leaves build artifacts in the source tree when OUTPUT= is set,
and picks up the host's KDIR on cross builds.

Could we rather default KDIR to the tree being built
($(if $(O),$(O),$(realpath ../../../..))) and gate TEST_GEN_MODS_DIR on
$(wildcard $(KDIR)/Module.symvers), similar to
tools/testing/selftests/mm/Makefile? vmtest.sh already passes KDIR= and
MO= explicitly?


> +obj-m += luo_pci_test_driver.o
> +
> +# Ensure that KDIR exists, otherwise skip the compilation
> +modules:
> +ifneq ("$(wildcard $(KDIR))", "")
> +	$(Q)$(MAKE) -C $(KDIR) modules M=$(TESTMODS_DIR)
> +endif
> +
> +# Ensure that KDIR exists, otherwise skip the clean target
> +clean:
> +ifneq ("$(wildcard $(KDIR))", "")
> +	$(Q)$(MAKE) -C $(KDIR) clean M=$(TESTMODS_DIR)
> +endif
> diff --git a/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> new file mode 100644
> index 000000000000..6a7f57853598
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> @@ -0,0 +1,278 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Test-only PCI driver for the PCI Live Update selftests.
> + *
> + * Binds to the devices that userspace points at it with driver_override, and
> + * lets userspace preserve them across a Live Update. It has no ID table, so it
> + * never claims a device by itself. Userspace gets a file for a bound device
> + * from the /dev/luo_pci_test_driver misc device, and preserves that file in a
> + * Live Update session. Other than enabling the device and bus mastering, the
> + * driver leaves the device alone so that the selftests can check how the PCI
> + * core treats it.
> + *
> + * Copyright (c) 2026, Google LLC.
> + * David Matlack <dmatlack@google.com>
> + */
> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> +
> +#include <linux/anon_inodes.h>
> +#include <linux/fs.h>
> +#include <linux/liveupdate.h>
> +#include <linux/miscdevice.h>
> +#include <linux/module.h>
> +#include <linux/pci.h>
> +#include <linux/pci_liveupdate.h>
> +#include <linux/uaccess.h>
> +
> +#include "../pci/luo_pci_test_driver.h"
> +
> +#define LUPT_FILE_NAME "[luo_pci_test_driver]"
> +
> +struct lupt_device {
> +	bool incoming_at_probe;
> +};
> +
> +static struct pci_driver lupt_driver;
> +
> +/* Returns a reference to a device bound to this driver, or NULL. */
> +static struct pci_dev *lupt_get_bound_device(u32 domain, u16 bdf)
> +{
> +	struct pci_dev *pdev;
> +
> +	pdev = pci_get_domain_bus_and_slot(domain, PCI_BUS_NUM(bdf),
> +					   bdf & 0xff);
> +	if (!pdev)
> +		return NULL;
> +
> +	if (READ_ONCE(pdev->driver) != &lupt_driver) {
> +		pci_dev_put(pdev);
> +		return NULL;
> +	}
> +
> +	return pdev;
> +}
> +
> +static long lupt_device_ioctl(struct file *file, unsigned int cmd,
> +			      unsigned long arg)
> +{
> +	struct luo_pci_test_device dev = {};
> +	struct pci_dev *pdev = file->private_data;
> +	struct lupt_device *ldev;
> +
> +	if (cmd != LUO_PCI_TEST_GET_STATUS)
> +		return -ENOTTY;
> +
> +	dev.domain = pci_domain_nr(pdev->bus);
> +	dev.bdf = pci_dev_id(pdev);
> +
> +	device_lock(&pdev->dev);
> +	if (pdev->driver == &lupt_driver) {
> +		ldev = pci_get_drvdata(pdev);
> +		if (ldev->incoming_at_probe)
> +			dev.flags |= LUO_PCI_TEST_INCOMING_AT_PROBE;
> +	}
> +	device_unlock(&pdev->dev);
> +
> +	if (pci_liveupdate_is_incoming(pdev))
> +		dev.flags |= LUO_PCI_TEST_INCOMING;
> +
> +	if (copy_to_user((void __user *)arg, &dev, sizeof(dev)))
> +		return -EFAULT;
> +
> +	return 0;
> +}
> +
> +static int lupt_device_release(struct inode *inode, struct file *file)
> +{
> +	pci_dev_put(file->private_data);
> +	return 0;
> +}
> +
> +static const struct file_operations lupt_device_fops = {
> +	.owner = THIS_MODULE,
> +	.unlocked_ioctl = lupt_device_ioctl,
> +	.release = lupt_device_release,
> +};
> +
> +static long lupt_ctl_ioctl(struct file *file, unsigned int cmd,
> +			   unsigned long arg)
> +{
> +	struct luo_pci_test_device dev;
> +	struct pci_dev *pdev;
> +	int fd;
> +
> +	if (cmd != LUO_PCI_TEST_GET_DEVICE_FD)
> +		return -ENOTTY;
> +
> +	if (copy_from_user(&dev, (void __user *)arg, sizeof(dev)))
> +		return -EFAULT;
> +

Should we reject non-zero dev.flags with -EINVAL here? That way
flags stays usable as an input if we ever need it later.

> +	pdev = lupt_get_bound_device(dev.domain, dev.bdf);
> +	if (!pdev)
> +		return -ENODEV;
> +
> +	/* On success, releasing the file drops the reference to pdev. */
> +	fd = anon_inode_getfd(LUPT_FILE_NAME, &lupt_device_fops, pdev,
> +			      O_RDWR | O_CLOEXEC);
> +	if (fd < 0)
> +		pci_dev_put(pdev);
> +
> +	return fd;
> +}
> +
> +static const struct file_operations lupt_ctl_fops = {
> +	.owner = THIS_MODULE,
> +	.unlocked_ioctl = lupt_ctl_ioctl,
> +};
> +
> +static struct miscdevice lupt_miscdev = {
> +	.minor = MISC_DYNAMIC_MINOR,
> +	.name = "luo_pci_test_driver",
> +	.fops = &lupt_ctl_fops,
> +};
> +
> +static bool lupt_can_preserve(struct liveupdate_file_handler *handler,
> +			      struct file *file)
> +{
> +	return file->f_op == &lupt_device_fops;
> +}
> +
> +static int lupt_preserve(struct liveupdate_file_op_args *args)
> +{
> +	struct pci_dev *pdev = args->file->private_data;
> +	int ret;
> +
> +	ret = pci_liveupdate_preserve(pdev);

Should we hold the device_lock(&pdev->dev) across 
pci_liveupdate_preserve() as well to avoid any races with remove/unbind?

> +	if (ret)
> +		return ret;
> +
> +	args->serialized_data = (u64)pci_domain_nr(pdev->bus) << 16 |
> +				pci_dev_id(pdev);
> +	return 0;
> +}
> +
> +static void lupt_unpreserve(struct liveupdate_file_op_args *args)
> +{
> +	pci_liveupdate_unpreserve(args->file->private_data);
> +}
> +
> +static int lupt_retrieve(struct liveupdate_file_op_args *args)
> +{
> +	u32 domain = args->serialized_data >> 16;
> +	u16 bdf = args->serialized_data & 0xffff;
> +	struct pci_dev *pdev;
> +	struct file *file;
> +
> +	/* The device must be bound to this driver before it is retrieved. */
> +	pdev = lupt_get_bound_device(domain, bdf);

Should lupt_retrieve() also check pci_liveupdate_is_incoming(pdev) (under
device_lock)? Otherwise, if a PCI core bug leaves the device unmatched as
incoming, retrieve would still succeed, and finishing/closing the session
would call pci_liveupdate_finish() on a non-incoming device — which warns
and then panics in pci_check_all_devices_released() when the FLB refcount
drops to 0. Failing retrieve with -EINVAL could avoid that panic?

If this is intentional to allow stage 2 to inspect LUO_PCI_TEST_INCOMING 
via GET_STATUS, a short comment explaining that would be helpful

> +	if (!pdev)
> +		return -ENODEV;
> +
> +	file = anon_inode_getfile(LUPT_FILE_NAME, &lupt_device_fops, pdev,
> +				  O_RDWR);
> +	if (IS_ERR(file)) {
> +		pci_dev_put(pdev);
> +		return PTR_ERR(file);
> +	}
> +
> +	args->file = file;
> +	return 0;
> +}
> +

[...]

Thanks,
Praan
