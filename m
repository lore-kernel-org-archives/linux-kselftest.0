Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273037;
	b=Pe1m1ASGgVAk5byiDGBk35Ja7JNUd8DcUTx98M2cvONWa8ycAHDehwsOwgiLlJi+zfxD
	 BkIvtya45yFFW4RPy0bMKjXVqO3cGgb6RAZ/48DMdIhV2tyqdLmbfmHoVVQzZMEL/inZz
	 VX01ipqfArMTy1HlCREYV/63eoddUgjPLj2FAP8AD3NlbFJQA1FdO9HIrp09vFxghQGAm
	 u+DN5rrH3m1AGRwhVw+9TlsBMuWsmdKV0sZKDgl/MU6JqCvfcyrLFULeVFaA8Qg+wQZee
	 fbhGwNxc7n3mjM6PllgYB3VDLg90tdl04mYFcofRCzSwmVAz1utW3H9EHchzwBk9d8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
	b=GIh5ZEKPcLhm3/73yrovmLPpttCSZCwJdKJtJEGxYvcJmUYc/FoHgvBIP/5k9WQ8rhUh
	 q7wsfe+1paNzkPqeoVlMmXtOafGzolbdgx8iDW8DdXKUrmvLd09/dhTzb2MEBtTYwe9pb
	 rFRVSlmDWt+IH9XvO3ZvaBKmJ1lw0OddIWg7msIjivTe6hAwjls8bzgB+JfZnCblOIFYX
	 AE7dDQS6zpJ2RewlUdiBGC8BfblcDeDoeolvsSuq+tGlfwQvlmki72vUEiVoOJk+DyVfW
	 rzAUIYOodTW9q4SVZz52aExmed1bvcVwWL9rGMB5YNo5Sou5xzbMdVeaWIHfbbGhy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9t8AgOG;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180F660A6F6D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180F660A6F6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9t8AgOG
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8642772b78fso2381482a34.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273035; x=1797877835; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=p9t8AgOGlvGQl4bVVfaPhmMEuwAIgB23pqtHixNCs1xR+xW/lpoPpkDbCnw8xinE54
         B6+do2CxJXRavOdG6Rh/Zt2gAU8/iNPc1qHetm/nz2REoFDdzd0k/08cjcpnpOAzd/qt
         2iaDYPfVbxQVWGNNtgA3dhj/09gBdDJzG/lFI2C+oDVBm8m8FrTf+yO6qnHT/ZJ66q21
         5OvDX4LrnLfp2CkAD/j+nFx5t2DUC+F5F+9vz4sOSAA1APaIXRlNfysauFuGo8IxIQRQ
         kTlkDaZ2aSjhpXdwgsBb+wsReFYNHiXJkiBH0FGUwrDzcmksIDh+MQwK6ghwI/B77gcW
         6VQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273035; x=1797877835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=a7TUXh9+Se6EIEZFjP6GbKflRWRiYqYvMYeqz67V6/sVR+qIykvaFeEbFwypI29w6W
         bddEHEzJ+s/W8ZntjUO3XbmrRSAQJqLYtIifc0v9LKrS5yVAqE7VcaMAZ7zPi7PIgOkP
         f6jgLhSUKvH+2Vny+IfQrrJLgVcXtiZqoKHRuEqy84OaT6cSW75KO9M7Q+ufgXzMSPVX
         1n52yek29Kt6MTCuI9vt666HA/27p5wiahyPuP2QqaErYotWT73A3127c1jD7WTFRBON
         RBwzVpEIlgaJwlez/0nK9IMHMLGhDPxhpE+ApyGq3nJC734UFf4dwRJywVatR6H1huvM
         pujg==
X-Forwarded-Encrypted: i=1; AL+hErGMxJT7/XSBV2foGMdE+mp99CgGPIysuNb1EcjhyjrORBqpqsVE+bnYD/mwjUmLAfXGZiJTmqaDYnmNIPvbY98=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gF6EjEKRv98l0bDsnwZLXqKbgOtXmMQkfuFrrbjrA++RJX8vJ
	hMmGS37edkIGTbSiIXjKXSWoCia5qW+mdxjrId/PPyxsAP99fWB9dHmG/wBgxCKbhjnRpE1surk
	zTI1K7LjUNKgLoA==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71b:80a3:1060 with SMTP id 006d021491bc7-71c625019b6mr6798305eaf.80.1797273034624;
 Mon, 14 Dec 2026 10:30:34 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:34 +0000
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
Message-ID: <20261214182938.3188494-16-dmatlack@google.com>
Subject: [PATCH v2 15/18] selftests/liveupdate: pci: Test bus numbers with pci=assign-busses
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

Add a PCI Live Update test that boots the next kernel with
pci=assign-busses, which makes x86 assign all bus numbers itself rather
than keep the ones it finds. The next kernel must still keep the bus
numbers of the bridges above a preserved endpoint, which the test
checks with the switch topology.

pci=assign-busses only exists on x86. On arm64 and riscv64, the generic
host bridge driver used by QEMU's virt machine reassigns all bus numbers
anyway, so every test there already covers this, and the test is
skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/assign_busses.vmtest.sh       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
new file mode 100644
index 000000000000..773e7a87ce54
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to assign all bus numbers itself, which it must not do for
+# bridges above a preserved endpoint.
+#
+# On arm64 and riscv64, the generic host bridge driver used by QEMU's virt
+# machine reassigns all bus numbers anyway, so every test there covers this.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+if [[ "$arch" != "x86" ]]; then
+	skip "pci=assign-busses is only supported on x86"
+fi
+
+pci_vmtest_preserve_below_switch
+TEST_CMDLINE_STAGE2="pci=assign-busses"
-- 
2.56.1.987.g2ec0ab4260-goog

