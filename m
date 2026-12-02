Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172015;
	b=wJ5wGeoKeGM+98sfX+CDANwB3zww8xCbdpPsoAg102GyKSaN198hWWOItQLgGl/WQYu9
	 j7qfcskbPUS39iaIDkM8FwTh9i9YOeSQB10k5z+CZobv4xkxStLsbdWuY2DeGEYp+XfrQ
	 vXJUehEb5cL0RpagPTbBWwi11aDo36/iRBooIJuG3xduwoqyud89KI/GntM9fFOWJGsqj
	 x3h8Ql3NcLMloQGLBUbwGIiPB6Pv7aoHK1D28c+Vm7qGJ/OUdw7X3zUaazrmf+/0zROuc
	 d/vUEVEXth+UNVPXD91eMPKnzcF0fTBkrEUYOCzdqJJtpXuNQXM0saMK3eRuCSTuYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=;
	b=JHP4S2/3oIRaTYxFbxVUUu8gxmQ8cZaRJVVD5C4qnIT0qcGc8M+ZMPT6uR9XnZLqLyKb
	 bXAAPlJ5GTV2Ip0QJbaO6Idx9pcfVHOW0BgnTcGQshaiBDeM5FcLCs0Vwbr9SVuc4b5zd
	 rB//mJf3m7cW+Tm7oYDnXLYh+zXALULfoVwQzMcy9pVBJscF3iFZysODw+ibzjFS1fUMk
	 gk4RWPKL1jweoe+K+C8hnfYBkFDi3/HiKITj8BCRYguMyjdptLUs31ZxJVZ3lUXNGNDo9
	 5MARiFKOX+jmSFqL+y3VS16J8gGOgLpWq7riGI28f3wQ/N0QpiHhkJt74uUUm+ojvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iaG/4kp6";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F2560A3837
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F2560A3837
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iaG/4kp6
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eac2a0602so4219447b6e.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172013; x=1796776813; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=;
        b=iaG/4kp63lhuDKD4RUWisrKg5GGB3C0rdYJtfgMltVCXYhIfFIlZtPa7jy0bL7Ehgu
         V+DBJbP367XxjgWD+32q6lDmLYZDeOZp+AV3Jn/NVpk42Ou0xzpTBP5VoHhc1kR8s+dc
         yEvG0D4Il6Ja4bSNrCNXuapTH7+7F5A/kICMtmIdo1rj7U6sJEXfPS1lOT3IHwcbdW4N
         jWrGghRLEWyVNQZ/suspv8l7TTSRff2e0ZxzK84nVxDr0kitk0qWtcs0s9N3BlhvRoGf
         QzTHHZndFr+qqPsqOc/5MisXsW/dU2oSlq/DgHz9PLfhIi9BsMUMpFQEdi3iilp1zuIq
         D1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172013; x=1796776813;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=;
        b=E3IrbWRvAQ1WrBqiLudHGL2lxAZ2wg2kIkooNOeOnTaqtGuthaDeITk8xyy9Px3YAq
         RxBKIR6BI2JU/0eUmTVd4QdDC2WOVU4A+VNKlcHUTx9nYRHMfe4GqjtRX23sXUwLufFY
         3KoXeVJ4LeA+xyBey9i/qjmAq5VciEW8QYAmBVqBRF1G6ZYDhR77wO/iQ8lcLBhrteoi
         zYx/xtFyLxQFBzCtcoHkmvC594LJqAb83h/YjJch8NhTST2bN5mbt2FolUX4rLdnFjFm
         q4PX9wyzFky/LURrmi8xcf03jGDAN20U1QRtd6PLLMuvqJ9Wnus0FgaxNVYOZWGsBHf0
         yJWA==
X-Forwarded-Encrypted: i=1; AL+hErHLlPLZoO4P7+9qFwYrV4SZgoTmp8YGLEX70DyYrOhcAybn/aLs7aCyAQPVCa6UxHvOH34+RdciZjx9vInYBVM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IkAFYsQAEfPHGfTwS4QkodBYJAEiP4gf+7dtMCr2wirxjO/Gm
	N6bKat8d0vBJuCUZ2llnkG3Y640AnA7p51d8pLkexOTg9v2XeR9ERWdJoB1j1mXktdJtP/cmFyz
	2frhcIt/S5ccZOA==
X-Received: from iodz18.prod.google.com ([2002:a05:6602:6f52:b0:9c4:a4a1:b54d])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f46:b0:578:c3ab:6abc with SMTP id 5614622812f47-57a0ae27349mr46578717b6e.32.1796172013375;
 Tue, 01 Dec 2026 16:40:13 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:50 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-14-dmatlack@google.com>
Subject: [PATCH 13/18] selftests/liveupdate: pci: Add a test with an endpoint
 on the root bus
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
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
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..e0d24a00aae7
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
+pci_igb igb1 pcie.0 0x2
+pci_igb igb2 pcie.0 0x4
+
+pci_preserve 0000:00:02.0
+pci_control 0000:00:04.0
-- 
2.56.1.911.g883d8bcb20-goog

