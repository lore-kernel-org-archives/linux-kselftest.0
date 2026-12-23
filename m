Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985324;
	b=S3LfjtEAs/hrL+SUzrDOSVxiVqfWuZi9goW1bkkpFtH1IV6QLt6ao5OGDcuqz8BJxUJy
	 lMWQsRsHVNf3IVPYm5fY/j6lX+1/fL51/W787nJgTDQ9TuRQCDYnywcwbPxAJFXOovzOm
	 E7OSfWnatbbJQjDsF9AOBm5TSQl0x/x3O9C5pJTGsF7v+Zd3DN5hDUiQQDt2ypR3W4Tno
	 6h6hO0VRIY4eqeBpJUeojGHDgFTVdhL4/0SzwDjMHPbSQ8VvGGe2DPTtWenguKi39qzcQ
	 uJvjnmsvmMrcrk365uVbiTWamgamcK8fmZuxYBl/szbx1QhNBUJMcpjwde2/FsjLOqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
	b=dhpkacnGKgth/PKoQXBe0G64d/vrc9xFf9sQBJTNisvwkI1DlyWvgQgP3D3kdbAmAM40
	 r7innGNWy2enoIeMrzHDGflFRKEhxKUeNfGCoVJ9qlvYUjHedPT6nt9gaKS/BP25+J8b5
	 vkAgfJ1lLadDm8trIEgoFdzmphQ6IR76SdWRPOUCTer+fpqZcUrxmiYPi0QcQvI10aIdq
	 WzA98cHEX66TpIxm2jqX9VE4W60oj33jgyzza043YumV/+aDhuBktExuWxe/otHTvq7b+
	 bNSwbCMXAcbZ0riD9l92upiw73Pod98RXTI+/LePLPkYfXCj9+oEbkPJrmu6MI4hrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GsNLaZEd;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44752606A690
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44752606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GsNLaZEd
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1678110c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985322; x=1798590122; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
        b=GsNLaZEdTfArRXO7oF2RpramqA2ECCqoH86F6eCOKeBdni56UogI3dwKIPiT1npIOw
         xDIao8SGgoKmjCEJcYCFxtj3OToMa66f8dVw9tc9Yjg8Rgrvk5zvjXTt19AZusr3mteO
         BlzMVgesLvV1WNehwSjHBMZBIn6C9MGL2aS6LvEHY7HAHKMDWw9uY2ZrEeMqzsItJyYh
         0Du8P+0hhPLMutJbzbF/58PdR+bpbZ06KwYJPSPs8wuxSoQ8wma2RWrdinhnrmPAWait
         4a8tXOyU4u/ED7qsep+n4rpk4nfVt0mvG8AmLbBgeiBohoxUXTVGMtk0mKHT7TXWwi3w
         +PUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985322; x=1798590122;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
        b=lUa2xOdAkl4NqQg0/b69/rGhJfp681YbNBVa2qUBF6kTIxvFKfK/NzGVj991bf3Ddd
         JiY7500m4q5BmZOcMg+IHjW+0orRdAq9unpO5iCmE+eIX7Kj50v9CWVpfaLpqSlqBVRJ
         KnSxhidqY1shIj10uAA23/ClOx9RWBZEvAmJMhC4/nNH5aZhG+jcgF8bCFrdIkTvHidI
         lr1lpQHajwyw7OqVTf0O644+w5VjEwfGoc3m7tKiCBvReXdtNz0aZjvbwg0Heh1QgDUZ
         +jI1KzvHA/YnNnyuIoKrNh20gtT6G3q9w4g5xHxuLYsRvophVwo/4w/Uf63f/QVo3PFk
         gVcQ==
X-Forwarded-Encrypted: i=1; AL+hErHQVRsGAEXZCTS8rlKh5IHFzcIFENPRh3b559gGd86fRNhlY4k8dcCqHx1iMRz4ZAUnF8V70jxQgX5AP/LBqfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwKQbohqaqxNAXMTgrlImtnfU9dfbRAYzzgg1r4W7gzpWIy4En
	pKmqWiO6TgA45tI0dPMpiU7bXCCsfkTJiv51Psj+CGVFSWAT9x8IMYaUaPsVPJZ03Spn9HdGINX
	x2r01DM9jtiK+3Bk6BGHA40Ww0g==
X-Received: from dlea13-n2.prod.google.com ([2002:a05:701b:420d:20b0:1b7:76a8:c644])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:c9d9:10b0:1b6:bd6:2e84 with SMTP id a92af1059eb24-1c9b8c2a7bdmr3488324c88.13.1797985322065;
 Tue, 22 Dec 2026 16:22:02 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:57 +0000
In-Reply-To: <20261223002159.724622-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223002159.724622-1-almasrymina@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223002159.724622-3-almasrymina@google.com>
Subject: [PATCH v5 2/4] vfio: selftests: Add sysfs_hpage_pmd_size_get()
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Add sysfs_hpage_pmd_size_get() (backed by a generic sysfs_path_get_u64()
helper in lib/sysfs.c) to read
/sys/kernel/mm/transparent_hugepage/hpage_pmd_size and return 0 or a
negative errno (e.g. -ENOENT when transparent hugepages are not
supported).

This will be used by vfio_pci_device_test to determine the runtime PMD
hugepage size.

Suggested-by: Vipin Sharma <vipinsh@google.com>
Cc: David Matlack <dmatlack@google.com>
Cc: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- New patch factoring hpage_pmd_size sysfs reading out of
  vfio_pci_device_test into lib/sysfs.c, per Vipin Sharma and David
  Matlack.

---
 .../vfio/lib/include/libvfio/sysfs.h          |  3 ++
 tools/testing/selftests/vfio/lib/sysfs.c      | 44 +++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h b/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
index 5ef515eda6868..eace9cba7794d 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
@@ -2,6 +2,8 @@
 #ifndef SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H
 #define SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H
 
+#include <linux/types.h>
+
 int sysfs_sriov_totalvfs_get(const char *bdf);
 int sysfs_sriov_numvfs_get(const char *bdf);
 int __sysfs_sriov_numvfs_set(const char *bdf, int numvfs);
@@ -10,5 +12,6 @@ char *sysfs_sriov_vf_bdf_get(const char *pf_bdf, int i);
 int sysfs_iommu_group_get(const char *bdf);
 char *sysfs_driver_get(const char *bdf);
 int sysfs_kernel_warn_count_get(void);
+int sysfs_hpage_pmd_size_get(u64 *size);
 
 #endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H */
diff --git a/tools/testing/selftests/vfio/lib/sysfs.c b/tools/testing/selftests/vfio/lib/sysfs.c
index 3845d81825e35..1c5af8c78115c 100644
--- a/tools/testing/selftests/vfio/lib/sysfs.c
+++ b/tools/testing/selftests/vfio/lib/sysfs.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
 #include <fcntl.h>
 #include <libgen.h>
 #include <unistd.h>
@@ -53,6 +54,33 @@ static int sysfs_path_get_int(const char *path)
 	return ret;
 }
 
+static int sysfs_path_get_u64(const char *path, u64 *val)
+{
+	unsigned long long parsed;
+	char buf[32];
+	ssize_t len;
+	char *end;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -errno;
+
+	len = read(fd, buf, sizeof(buf) - 1);
+	VFIO_ASSERT_GT(len, 0);
+	buf[len] = '\0';
+	VFIO_ASSERT_EQ(close(fd), 0);
+
+	errno = 0;
+	parsed = strtoull(buf, &end, 0);
+	VFIO_ASSERT_TRUE(!errno && buf[0] != '-' && end != buf &&
+			 (*end == '\0' || *end == '\n'),
+			 "sysfs path \"%s\" is not a u64: \"%s\"\n", path, buf);
+
+	*val = parsed;
+	return 0;
+}
+
 static int sysfs_val_get_int(const char *component, const char *name,
 			     const char *file)
 {
@@ -190,3 +218,19 @@ int sysfs_kernel_warn_count_get(void)
 {
 	return sysfs_path_get_int("/sys/kernel/warn_count");
 }
+
+/**
+ * sysfs_hpage_pmd_size_get() - Get the transparent hugepage PMD size
+ * @size: Output pointer populated with the PMD hugepage size in bytes.
+ *
+ * Read /sys/kernel/mm/transparent_hugepage/hpage_pmd_size.
+ *
+ * Return: 0 on success, or a negative errno on failure (e.g. -ENOENT if
+ * transparent hugepages are not supported).
+ */
+int sysfs_hpage_pmd_size_get(u64 *size)
+{
+	const char *path = "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size";
+
+	return sysfs_path_get_u64(path, size);
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

