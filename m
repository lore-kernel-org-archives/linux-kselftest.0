Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273033;
	b=R/j4UPvoOuYofTjUjFrJnYTuNnDlOhkUbsVoL8L6je09HbDXBQfH9otCUi/cXaVQ3mmH
	 ZzD0p4t20lvjQD9p9BQWwWwjLym1HXFiFbn8E/EvpvV9AJmDFgC7Fa05ANTFy3in25lUD
	 FRknOZJx7RR99wTjDQ1AIWFFciDw3SLR4Vs9+HSfoAYVgWE3R+YG6glwNms8Q30LuPnXP
	 6PjBebDT/34Sv6O6AZSJud4VGvyu5+J2HMlEi+rrHs+ZMmSAulRfjonY5LCHm4VOwxzWi
	 IE6TpqL35WMYtT1NFcd068wwHZmh5c4nZL+6LvqCg9ssb2QgQ/iej9sKVtQZBNDwqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
	b=MmNy3RAgla1i2pha3/6hZUMerDhjmUpL0wlcUwf556/IpX1GECy4KA6FiO3t8rSUIAtl
	 bUqrBgHIxcPNq//honcUGYtgu4BVU91kzQM3PGJCQBX8ku9VpurgLmcArl0+xp/Thyalc
	 c+OQytojCDaiTYJ+K83cBfUXAxObUKfWqmm4ixxu5nTQ9qlmv0Gv0J/YUZs1LWs1uqK2e
	 iNRT2WomeXMJ2ki7fZxtBfcDCGtE+qXFZH22rb1jWti3DAIwfJjFopvLpmrHaOJz4+Tqt
	 ub+nxNqeKlbfTw7CT8123BlRAq5WbDAc4GWfJvjcoq4qK7g8IxIfugrU8EweyVb81vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pfZq16Ha;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948C360A6F41
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948C360A6F41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pfZq16Ha
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71d1eef25easo181772eaf.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273032; x=1797877832; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=pfZq16HaecNQHVqvCCYnU7nw61CpXYX7dLoQZGolEj3kdYMo+K/SKA/lEfwVcvKJD7
         aVuhc8RqhouoheN2GlfUkG8JbVMu76erZOUFEmSm5KjghPqs22TAiXxXz+aTTYaQGdID
         YNSu5DGRKilxlLX8PSw0oQ+6HWRI/u5LvHlYdZ6Yol8nu956gqfLva6WFX4agVO8tjg2
         7SMMbjOlPt9mk6uACzREVXDW4Tw7qYasnbqIpLR7UgpP+CZXdqsTLtG9+4+gB232WFje
         CveqIbTqy2Egbssh1HwvztmU8ue/Ru7RGu2i4zz+WqJYg/8xwBoAwb71kBcBXOm0sXIx
         Ht0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273032; x=1797877832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=rzZ6ROIgZq/JxRgInsL1/B0i6dTMx9LVKfCMZwrjzPUtvMYI/JDQsPIwC6KQApuZ0z
         l/kQrfHYesYBXItOYch3vvX7HMYXW4V0ZlX+m7UtrWLk7oMwflJ9RDMKy4gE2SwljUao
         ZmrhUOXlAzKzWBDlNKvkKB1IBHOPbQq8gCS0d/HG+KXgskXmp/bB92NpYG101sFe3u8H
         pA6T1fTpEoyRBOuYvjwUYolabu+Jn5FNfWUS+XqWmRI4Md63TEJA0myAQqKaKFc5QxJo
         XgFpjBC/NuU9iWsaeUgiNhtXiphGXDVcXuUSoGNsrUq10X0d67Bl8zAXcbNJfiLiZy6F
         pQuQ==
X-Forwarded-Encrypted: i=1; AL+hErEeZt54uM+l2NRwZNa4BAPQQ5MJvIPKcbu8ZsuZXMvaairTCxAlLcPSmPfDG8xqFmhdpKwmDsOYSyge6ryxeLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mnjb4RSPL7zRzNyOoIb5hJzzZLBp5B/tDX6LRCR7vTZxMlDnT
	f24z0IUI/FkBwtHPdqckihOg4HTSxG+tZ2dU4+0wIgmZpn0l0/6X5tVpRt1aGMSIjLcMeg02JdQ
	CDTZUz2w9xO/9kw==
X-Received: from jaav5-n2.prod.google.com ([2002:a05:6639:1c5:20b0:622:97d:f535])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr6095754eaf.55.1797273032232;
 Mon, 14 Dec 2026 10:30:32 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:32 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-14-dmatlack@google.com>
Subject: [PATCH v2 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..ed6e3ff14b5c
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_vmtest_add_igb igb1 pcie.0 0x2
+pci_vmtest_add_igb igb2 pcie.0 0x4
+
+pci_vmtest_preserve_endpoint 0000:00:02.0
+pci_vmtest_bind_control_endpoint 0000:00:04.0
-- 
2.56.1.987.g2ec0ab4260-goog

