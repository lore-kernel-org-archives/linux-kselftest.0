Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275188;
	b=deAZKs4QXmWyOGiUNo5QexWISWBsfyfieZd+dHsXckpf4m9awoitJZrSJb0L9c3YWFn2
	 amLPC3HaivuD/WafbwNKbKCcijBfdxC5qD/CbVTptZaz14rhVYN57/ZGroIn4WGrbcAFS
	 6HyH0j+32v8VMyqQbOiBe3T7E+eaB8TY5HW6wURRJekOzUy0qSTR/KOn2YubPIX+8k2z3
	 DBivwSN/1JsW3+J7D38F4mwafTJFRVBAJoA6Z0LqIlyF83LfG32uoOThxeIaeuhA4yNlK
	 JE5gdEWRBzzbW2pWpJ79fZRwRnPeEO9cSE7gGMTzjJPhOKxQ76kg8HQAML0+KGBt7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yZ5dIqCWqW26zjvpOKBZZYeZ1KCRlwzWlpJwaMze9Fk=;
	b=iLV+KB9WNPylgCdmijOWDDEf/fgo5YnMOsNZ0z5rHQjvr1ra5a0+uI29CbR++Pq5Icy4
	 Kd7x3VypQvRLc1ApqwDX7AfCvI+uj1dTeH02DuRCpOqIkFkOTGVqHy5kt2tWaaNLCs1t8
	 hBEIg5VdYl9DEMiGmmx7yk7r2h4ufC4uNf6VHIHkTEDAH6i0W3qh2mAwupfe/51kDE/os
	 3Vib8pIl1Xr7CSVYrQdaMxSIeKFNqPYLowH4Uc1nLuG3+WEqm8x1EieBGvYYFmQTSks7r
	 cLTX6D060uHOhko6hkPmbZK9XHfLbSPNjgIWZTBQ1dds7bTtZXZG+1Hrm6SnLRvwV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VrDQaDaT;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCFB606A33A
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCFB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VrDQaDaT
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad06319caso3971532eaf.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275187; x=1797879987; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ5dIqCWqW26zjvpOKBZZYeZ1KCRlwzWlpJwaMze9Fk=;
        b=VrDQaDaT2ZAxnKz2ZBb83EfsOwd5PyBBKTaHCZMVzFWlu2xFNX281zddiVwuTHBYVE
         yRIukbii9Ac9moTl1WUw0b8ZO1fv6mJXwVhiZ+NPbymsEtpzqOhahlDmdoKI9o60ujXn
         HR3etMfaSwGPMCjs5/VXmHvx6MwtXFEubo1FnJzNVdog4t3Irp+HBnvmlOyULcOKlzBN
         z++2pdwUmadzy1KHJQu6KYeD2jd8Coo3yRsFn/7byUNmOIUjUOxdw6XQzjAsK4mrYecF
         9LHw0e2zlmCY9dGhZ5otSadyDBscDtVfFFt6Yb2SliIyf3vFriT1vei6UW/e4y1rXPG7
         TFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275187; x=1797879987;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZ5dIqCWqW26zjvpOKBZZYeZ1KCRlwzWlpJwaMze9Fk=;
        b=i8wIU7xxRNkU1KsEcgOiRoMknGfaFgWaWSgeBB8Mi66bV4NSkOzZOAxcZ6DZuEtXrw
         VmKgV2BJhThb66Gm1Ly7+utrl+pzEEr50jILclnzJBUrYEEoDVRxcYp9nGjt/0c3KIRj
         kgtJAxbNJ1lWs9/cdPxNXP7hC0a2tLjXUMqqpJ7ncf9N1GaAyen57E41GWneAbN2iXtt
         9xJKWxovYuPpZmB8Ng0WgCRQIRpw3LldOukqGxTa8bzXOe4GEHg48GF22cj3FdaQ26oa
         mHo6LQJrfDF7Pw/FYRZFVatVHhzRGRySKzKLe+ov+NRS2y5+TwWemiWeFAL3gGyUK+ac
         7NaQ==
X-Forwarded-Encrypted: i=1; AL+hErEAqUHs7uYP4N52twlm703/kUFoxZNKxpDNwfcWhVeaXdAJs2XBHQijXh+JFtcD6md+0z9PMWRzBZtUkWJV3GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jj2aGniD+exHrPgXvK9ihnhnoQxA0zYCVyFEGG5vTrmjha007
	BGijUOsN1TVua/cgbb3oTrmJAQZAQDTiKoTddNzGNGdFPwxfli9YsOLfZ1W08FcXxFLrg7QX6vh
	fWibVA7Lx3w==
X-Received: from iliy3.prod.google.com ([2002:a05:6e02:1183:b0:520:6d86:da98])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:81e:b0:71a:e1a9:4b74
 with SMTP id 006d021491bc7-71c6250a296mr6618131eaf.72.1797275186638; Mon, 14
 Dec 2026 11:06:26 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:11 -0800
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-1-bab31945668e@google.com>
Subject: [PATCH 1/2] vfio: selftests: Add kernel config fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

VFIO selftests do not have kselftest config fragments, so neither
"make kselftest-merge" nor scripts/kconfig/merge_config.sh can enable the
kernel options required to run the suite. In particular, CONFIG_IOMMUFD
defaults to n and CONFIG_VFIO_DEVICE_CDEV defaults to !VFIO_GROUP, so
iommufd test variants are skipped unless enabled manually.

Add tools/testing/selftests/vfio/config along with arch-specific
config.x86_64 and config.aarch64 fragments (picked up via
config.$(UTS_MACHINE) by "make kselftest-merge"):

- config: VFIO, VFIO_PCI, VFIO_GROUP, VFIO_CONTAINER, VFIO_DEVICE_CDEV,
  IOMMUFD, IOMMU_SUPPORT, PCI, PCI_MSI, PCI_IOV, and HUGETLBFS.
- config.x86_64: Intel and AMD IOMMU drivers, IRQ_REMAP, and Intel IOMMU
  debugfs (used by vfio_dma_mapping_test to inspect IOMMU page tables).
- config.aarch64: ARM SMMUv3 (ARM_GIC_V3_ITS is selected automatically by
  arm64 when PCI is enabled).

Enabling VFIO_GROUP, VFIO_CONTAINER, IOMMUFD, and VFIO_DEVICE_CDEV
together allows all five libvfio IOMMU modes (iommufd, vfio_type1v2,
vfio_type1, iommufd_compat_type1v2, and iommufd_compat_type1) to run on
the same kernel. Leave out CONFIG_IOMMUFD_VFIO_CONTAINER, which depends on
!VFIO_CONTAINER and is not needed since the iommufd_compat modes open
/dev/iommu directly.

Whitelist config and config.* in tools/testing/selftests/vfio/.gitignore
so the fragments are tracked by git.

Signed-off-by: Vipin Sharma <vipinsh@google.com>
---
 tools/testing/selftests/vfio/.gitignore     |  2 ++
 tools/testing/selftests/vfio/config         | 11 +++++++++++
 tools/testing/selftests/vfio/config.aarch64 |  1 +
 tools/testing/selftests/vfio/config.x86_64  |  7 +++++++
 4 files changed, 21 insertions(+)

diff --git a/tools/testing/selftests/vfio/.gitignore b/tools/testing/selftests/vfio/.gitignore
index fc14bc18bcd8..527b9d9c79a7 100644
--- a/tools/testing/selftests/vfio/.gitignore
+++ b/tools/testing/selftests/vfio/.gitignore
@@ -8,4 +8,6 @@
 !*.mk
 !.gitignore
 !Makefile
+!config
+!config.*
 !settings
diff --git a/tools/testing/selftests/vfio/config b/tools/testing/selftests/vfio/config
new file mode 100644
index 000000000000..b14da872dc08
--- /dev/null
+++ b/tools/testing/selftests/vfio/config
@@ -0,0 +1,11 @@
+CONFIG_HUGETLBFS=y
+CONFIG_IOMMU_SUPPORT=y
+CONFIG_IOMMUFD=y
+CONFIG_PCI=y
+CONFIG_PCI_IOV=y
+CONFIG_PCI_MSI=y
+CONFIG_VFIO=y
+CONFIG_VFIO_CONTAINER=y
+CONFIG_VFIO_DEVICE_CDEV=y
+CONFIG_VFIO_GROUP=y
+CONFIG_VFIO_PCI=y
diff --git a/tools/testing/selftests/vfio/config.aarch64 b/tools/testing/selftests/vfio/config.aarch64
new file mode 100644
index 000000000000..83d144ae08d0
--- /dev/null
+++ b/tools/testing/selftests/vfio/config.aarch64
@@ -0,0 +1 @@
+CONFIG_ARM_SMMU_V3=y
diff --git a/tools/testing/selftests/vfio/config.x86_64 b/tools/testing/selftests/vfio/config.x86_64
new file mode 100644
index 000000000000..f1739e3e34b3
--- /dev/null
+++ b/tools/testing/selftests/vfio/config.x86_64
@@ -0,0 +1,7 @@
+CONFIG_AMD_IOMMU=y
+CONFIG_DEBUG_FS=y
+CONFIG_INTEL_IOMMU=y
+CONFIG_INTEL_IOMMU_DEBUGFS=y
+CONFIG_INTEL_IOMMU_DEFAULT_ON=y
+CONFIG_IOMMU_DEBUGFS=y
+CONFIG_IRQ_REMAP=y

-- 
2.56.1.987.g2ec0ab4260-goog

