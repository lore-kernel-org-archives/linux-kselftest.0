Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273037;
	b=und7KZqzGrqn/YvVBNE0qK9UUewsjSkm+VpriC5KqgB0M69g+Dh64ZPi+420grLCxbAI
	 kM/JbvUti1eY9FBrHMaa29S/6m2ap6WhNLhOGqWj/VZRSpV0dD7tS5dQ5SJf3zCnjvv1T
	 MSmWt7CAjAFe6rdn9pKBlqsuXQPjqpmzBy2ruJuFefYbk4jqLSTjVd4Sdn7uqEKQFLadT
	 Xr6YAhE5yxW4vr8rH790hjQ5bqwq+Xu1K4rFL7A3qzwq4bNUL2QzxxhHGZXS0KcZckhm8
	 9POTHWKUrQaRhnmEyunk6mvrTmpcfb1aJaQ28dR1fRck0dwZCQnOFMVXNaIfQEmouig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
	b=XSrRyQ71JrAhqRkkgpo/dU2wM4RkTB6+oGG7Bnd1WSjc50TsFsvyTq7acxE0iJOaeWJe
	 vkJtS/w7X8d4S9hSNeRlvWw4oFwGENT/VWPgFgzL3PHvOvc8qV8ZoRwuL8+Q+wW5DwDQ7
	 lr+UblVc92zxXbA0WvRCXH+wrZgJlAM4dXLtCfVo+oWLugQqxMqKKxNFVnBiqfvXSeTlk
	 QPY8A+2uS330BF5DpvaUasPOP+NcnKGoN+rq474ptRQ101/NpkXEn39Pt11lGm1j4nrDp
	 D1vzhpYbtf9Ok0vBUd6IlJ6jeZN4QOqoPZ0kVqoUCB1jdbd9krnu+V9RKGtpiGbn34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BD460A6F7C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BD460A6F7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so4903989b6e.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273036; x=1797877836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=JPUFukYyqLr3dFqX0o9lrqXyE5+RIfTp8ZqyhWolRN1RHFyW7dyoepERdX9XPPVKbs
         g6LBDAfvZqpIwyuoLHlp64C5/lu5CedB+2bM3btXqjUc8W3bpnDXuf/3kO5iW8d63TWT
         P02eDVol6eDzFm53k5SS27qcEVLUz7zzOrCvb52vPF43PGw89bO8R9ltTjmUhBaXMWfw
         029Hhmla2OW2yVyNe/TCgDUjHddK2iHtuGHgkD9WDX5qV3tAm17dktBn0XmDvVu7A89a
         9CsWLfnrq54a5tgyWdzJlZHEOzRjNlBoAijCuzUsw7IDw58rKTjGB1YqVCnmyh6Gxm/L
         0GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273036; x=1797877836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=ocCGnzasqoQWcmz5iujLUd4NHp4kdrpUn2A09xdNkzdAV7KDgUTJ3Dom0TvxN5/p0j
         UCYBJXS5RWM7G0NjhXova+VmOGiV2qNyPJd3sFKDrdF7QaHxDt4rA7irmxIEEdNm71DJ
         r6L4AJ8FvJrowEb7c8z5/EUCweYsYnSC8piHM3ZqBtrG8+LdOfysLaKEdlo3TxIlGTUe
         y8Zpm7h3WscCgABVfloRoLCZzE++cXljxF4rXP1JOZGVEZoISGz+jvfIbjbSpT1/5AD2
         WP8i7pCqmfHtk8pR20MZBEBBvYangc/yhlFgt4hhHWlye/vdWcOJ7f0MoujV69GJQluj
         hCYg==
X-Forwarded-Encrypted: i=1; AL+hErFi6Ivf4EgRo2mzj8S3tRAogjriQ68rsnj4652ysqjwPRN3OL9u5NERnqImwaUJBn0GB7Ez8UMzCWmcB9eI9Tc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m1YAGAiRAkje4fVcrLxGG13Qyw5maNSZNoL2s20XwIwL03A2R
	LFu56s5cbTjRXiiXNtqFQftj82TJFC/tXnZAEGfhKm+utlUcppeRZ++Knc9McdWHcjkLjlTJdrJ
	K877zHni1WLBhXA==
X-Received: from ilbdx10-n1.prod.google.com ([2002:a05:6e02:420a:10b0:51e:1b8:eceb])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:205:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-71c5f9f1058mr6897630eaf.10.1797273035788;
 Mon, 14 Dec 2026 10:30:35 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:35 +0000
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
Message-ID: <20261214182938.3188494-17-dmatlack@google.com>
Subject: [PATCH v2 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

A next kernel that reassigns bus numbers with the same settings as the
first kernel may produce the same numbers again, which the checks in the
next kernel can't tell apart from keeping them. With hpbussize=16 the
reassigned numbers differ. The test uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..dc2af8247720
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.987.g2ec0ab4260-goog

