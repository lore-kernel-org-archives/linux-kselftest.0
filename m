Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275187;
	b=XHNFHskF5XJgTE/NYwvlhzEVwwgqMnvvl3MMEDov0YHkRJqmAW/E2UaFpk4/iZnHQZlr
	 1PtZgQFqgx32mq3YSjgPqF9TuC9+dVzLZJaNe0p1LGp9xfUybdcW+dGQ60qXx6SXoSCa7
	 dAlbtLR7EI+itlBz8S45mVH5Ta8odCUVJ2AJPrMgMcWENiBMcsD24G2eqiiWS8hxt50dF
	 w9/EYwtR9LmzqV/12pAfTuRKcuNj7z+FZVoOHwhuZ45N+WFXy+epiXU8UGGLhyBFl1Odj
	 BON0PKXeFAWs3a8VkbZkgHVDvoLf/6KdNsmpogBUL3a5YcfjVJARlHJR9kx9D4phYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
	b=mNQ2/8nz7w8t9zk8aYHUp+1Li9NORqib0zfjzTlO737DjgKCBcCPQRjj+ZUFIZ1mih/X
	 Tpn3KQjTC85wJeqT6o0TY7ZhVBCimb+OYFpIU7OHKdN7cebuJgE5yzJtdnYXKwbtE/OBF
	 CtLQFktrqVHlT0E+w/Aff3V9EQq5GupQ/ZuJBOyNiFjixWSpkEq4XTwzs/LJJlTChugv2
	 zVxMR7uFd2c0LIvym7bfXPK0H9L9HWGjNoohH6tX4NCrLFhHEc6OmVSaSKizxgWrQ2o0v
	 7benJkDF1S2SopvolQnbBE74PbfszF2UYUj1VBgMQf1+xWFF6wxBsZm9SLXalkR63ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="B7Q/Tcjx";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5012A606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5012A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B7Q/Tcjx
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4f8281066c4so4731393b6e.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275185; x=1797879985; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
        b=B7Q/TcjxF5HFDj3PWPx41Cb4E1+LUu4ouduY9ArK8B5rvVIPNYPIJaQZTbTNgM/eN6
         FEBCLvxL/KaH9kzP8p/j6/K74zxXS+PX3w1Kto0tliUHvfItvaabroCRVoQTocHrsntH
         VISBWbW0z1owFgIvtqr3wZpVET63jLCH09OvAe67Xy3u3A6JNZgNQP+FkhC4eoYO57+1
         Ev+2GkO6XW9QEY36K+Utk/Unsx0e6EE8pznlmIvy4/gyLeP8nvCQEGW5FHGU+hTOdndA
         K5IGrl7BQW2gwGFEpy4aX4Nkl9HVygX2RiYIfYkLtJtr6JL3EBD95wNrWDyxjhBJejjB
         DXqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275185; x=1797879985;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
        b=lPmBAb61n/l90kdHc8TXNBkh3mV26++YpnwS7cmTWUtdkBYbIgY4z0qU7YKG0MykWB
         F/vsX10SooElqXXyZWh/tDa8ti6Y5RB+fu777XmnMGY4Ff/xbBX5rXb4SvYMifgWTQQv
         vXWkEmmUmeCwcSuQ76bHPjKvXi3bakbXZz+5LmNhFiEDPtN4+xNT/mYzViOLhiHw0um6
         lTAJBP1jhLWN1zNsRkJa29so8h3AINY7380o8gvYu6+gbFn1qVgUtWbcLGzEZNfF1OzF
         Ag+zoYDCkdSlX0/pCeAEbeLSW4pVUseklqFSwI5tF7YssKVJ9lexHLb8n6VGARq6QRys
         4b3A==
X-Forwarded-Encrypted: i=1; AL+hErHYknvGA3/3bj76yXJMqBSeQ/p4le+gLKQQXEDO3ydygksvlusBK/wZl5LeRQWaSvvgNrZWGN9MkZ3x9SmqHAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MdzA4u7y1y/TNMheMexhfpc1YjSkR0omVtPAvlUhCWx+2dnQp
	PdSB1VLDUJ5jH5YMJpG31qoeQfF+ygUjXGSW2E/ElOJcYnKekgQcLL6gHVF1RzMO3XojFZFhYx2
	qriYx57rvbQ==
X-Received: from iocqz3.prod.google.com ([2002:a05:6602:a8c3:b0:9e9:e439:7535])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f08:b0:71b:788a:985c
 with SMTP id 006d021491bc7-71c62068c91mr6800619eaf.0.1797275185006; Mon, 14
 Dec 2026 11:06:25 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:10 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACI+IGsC/x3MSwqAMAwA0atI1gZs8X8VcaE10YC00ogI4t0tL
 t9i5gGlKKTQZw9EukQl+ASTZ+C2ya+EsiSDLWxtrCnxYgmotPNJeiq64FlW5Kpp5sK03eJaSO0 RieX+v8P4vh/FY1BhZwAAAA==
X-Change-Id: 20261214-vfio-selftests-config-f577b0189dc8
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
Subject: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

Add kselftest kernel config fragments for VFIO selftests and document
how to merge them into a kernel .config. Having these fragments in place
also gives upcoming VFIO selftests with extra Kconfig requirements --
such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
silently skip.

[1] https://lore.kernel.org/kvm/20261211190049.1029532-4-almasrymina@google.com/

Overview:
- Patch 1 adds tools/testing/selftests/vfio/{config,config.x86_64,
  config.aarch64} and whitelists them in .gitignore.
- Patch 2 adds a "Kernel Configuration" subsection to
  Documentation/driver-api/vfio-selftests.rst.

Design notes:
- Enabling CONFIG_VFIO_GROUP, CONFIG_VFIO_CONTAINER, CONFIG_IOMMUFD, and
  CONFIG_VFIO_DEVICE_CDEV together allows all five libvfio IOMMU modes
  (iommufd, vfio_type1v2, vfio_type1, iommufd_compat_type1v2, and
  iommufd_compat_type1) to run on the same kernel.
- CONFIG_IOMMUFD_VFIO_CONTAINER is omitted because it depends on
  !VFIO_CONTAINER and is not needed for iommufd_compat modes, which open
  /dev/iommu directly.
- Arch-specific options are placed in config.x86_64 and config.aarch64
  so "make kselftest-merge" picks them up via config.$(UTS_MACHINE).

Testing:
- Verified scripts/kconfig/merge_config.sh against both x86_64 and arm64
  defconfig; all requested options are set to y in the resulting .config.
- Built x86_64 kernel with the new fragments and booted in QEMU with
  intel-iommu, pci-testdev, and an SR-IOV virtio-net PF. Ran
  vfio_iommufd_setup_test (6/6), vfio_dma_mapping_test (all 5 IOMMU
  modes, 4K and 2MB HugeTLB, Intel IOMMU debugfs checks),
  vfio_dma_mapping_mmio_test (10/10 non-partial across all 5 modes),
  vfio_pci_device_test (MSI-X, reset, BARs), vfio_pci_sriov_uapi_test
  (46/46), and vfio_pci_power_state_test (3/3) with 0 failures.

AI assistance disclosure:
- Patches, commit messages, and verification were prepared with AI
  assistance (Gemini) and reviewed by the author.

---
Vipin Sharma (2):
      vfio: selftests: Add kernel config fragments
      vfio: selftests: Document kernel configuration fragments

 Documentation/driver-api/vfio-selftests.rst | 18 ++++++++++++++++++
 tools/testing/selftests/vfio/.gitignore     |  2 ++
 tools/testing/selftests/vfio/config         | 11 +++++++++++
 tools/testing/selftests/vfio/config.aarch64 |  1 +
 tools/testing/selftests/vfio/config.x86_64  |  7 +++++++
 5 files changed, 39 insertions(+)
---
base-commit: 1b9f56d5675fb1118f75bdb6d0f58d2d3aefe5c0
change-id: 20261214-vfio-selftests-config-f577b0189dc8

Best regards,
-- 
Vipin Sharma <vipinsh@google.com>

