Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871038;
	b=lwhy9vIUWcVA2kr3KxORJeFST6kDb2nTQIb/etPmm+uT9XERcCHqMwlD8NkVNNMr31+J
	 R4tFvNcwbjrgy13YrfPTk8Klh/J4r60XsHXyqNVWwxr5n1R+eq38pm1un3n520Ipw4+mM
	 AhY/gOTl3R9Z4Qm5XFSVfA2DdZDDtDT6/9K6J6l839c6lIejZ7rl+JfNCbemPtpsBM8Ot
	 Qz88+f4JqdiSL+TcszQHdOs569Nf1P7yj5NFvSVJPq8STz0K0eYoV+Zo13joBivyEhS0i
	 gGAogupw9t+An/BAhAflqVx66AFpFwmaVvh937/nxTMYG9U2mDoz/WeKnfn3IjuSAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
	b=gk1WRarHNTL9K2YO11V5zoBk4I3Q/yP1o5GKm4qqJqv6XjKT02YMokSvPbB/hpqJ3+MP
	 A98BTkjWhgNq13lrQuJvIGhGinw3kD7JQA9AhOQmc18MZwfM6InFZW8gpDTWHfVuasxt3
	 CgXA7JfOFMumfMQvzad2abcE456KXrFR4nxen+bT/HFhN2wBfgE0Xu4TvlhKPiAvEMaxE
	 NK48bbHYUeC2EHs8UxtcyzGM5CZ3cxkK8fQCHacgc8C70i/0YQLds+7rXr6BWC84uDYpl
	 WWYXWCkJUGvZkoNffmkNxtScuU09HuttwEnNzlDp/pzXDdmEc27N5MCl9/d2DspehFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uR84/1Ha";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012F4606A330
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 16:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uR84/1Ha
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95302c86c24so168500885a.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 08:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871037; x=1798475837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
        b=uR84/1Ha0e3HBG257ZjxMEyVSys70P5Ft9HSnqvLLXxG5ScFhwjDwbAIFzR3Iz7zE6
         rUT74otgc1QnsgFJFnc0136/DeKVCnVXXv4gym+q4izD1cMcMC3oJI6XI4mrV8/+4Az/
         22Y815GgeVmhAzka4YTSVaAk5kKeo5MHqxMjYuqZtauJZ0Zvhj37IvAjs7Ks4oAX9aai
         AfRqOdhNeRKl/elc3vU4Unx4gq8e/QeMr79QtdiLcFk2kKMWqUXSCnfnI00FtZDXvrnG
         z1iquV5CbOfw7q+OcbkummGMQdvruZL288X0BXbFFiLjWDG7LbXlsox0EC+5lqs3qpOy
         DPbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871037; x=1798475837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5EiMKPiWEFBFYq61U7lgB2NfFrzemsFZQnLZqbYbMdE=;
        b=BXUGo037TK7Oeyee4gFTPyDQsWV+/5aZaLdHTclwDfmszqddh8u6eAB8cqpaYIyC8N
         171tZgPt4mG2n4eMWJb2IQYEeFt7HHdHwly+WRKJT2/HRnpEaqgQAddCaL8UnM69YWKR
         daKmzqFVu22k0uOb9mQCjQa0P1NkdqtHxfLlKTwE7WP688P/r05i2a5YgGCqM1OzHGzL
         chc3MPCHcUdBXilYkO1+cjEjUUUTn+3O6dr2q6XSUrPJ5cQEY2bcGjx+SCh3K9IJiXZW
         3tegftJJeUXnKufEae2d1zS/lpHpZ+cZvnJNSzezAIXxyO6WU8iYeAc4elG+SGfJEmjL
         Pcfg==
X-Forwarded-Encrypted: i=1; AL+hErGDVlRKulBx6X118YG+ULmTjGEZsLwoO5Srra7SXT6USH2j25mfw87fm586ljJBwAg0AOBeJFy+26UPMTD0i0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUCgRsB3XxR2VSe/SCC6mO++8AEOwKctgNVgT/bOQKatzwjN7g
	ygiURUnd/c3js8z3CdmBuX0T9ZkzxixxknFCwKt25vcRHsBulop2OzHe
X-Gm-Gg: AZFdTZdO7XCxpusyexScI7bisT6EZY/dW+hpNrKaBjjex4L1LuA+xP7Z5nOU79nezwm
	3lQwZH8RbYyyxxXVDiUVqCdjvcp1TR+Cl8vN/MIpTB6NFsV/TMhIzNIlJjuhAbgcsqEGB1n5+Ep
	CnbNGkaFSnug+NM5Tu5uqTS5QGyupPgSNrHX/xmA8iuNfjbnzwc7SRw9+WibP/FY0k7AXoOl1HL
	VJJsRpkHsCHFcmA54cFmMNHA6T9uhMFUgY+ornA8hc3q44RSFGRq/q0H9Qw2Qfzb8Wb2NCmHWdl
	J/LKdFCWhEv+DPWOXbREn765OJqWSVphkj5X8bL2bGVIeptCYGtzxbiDOg73yzlj5ox2MqhUy9V
	7rUNMpw2HdOnRem1MRl5SrKB6P3OFizXjcDhEkR2/aspNrSE5jv9wJeMqvQVqPBxh2bkm2LsU5q
	w9pmWTnZ672l/J+Wo3iGsNR0daw/rFR0Kw1j7mabbTMj76ziMT7OyQYjkgeUQcQCEuo63BpPDt1
	LOvfv35pRfj9uLufUJEc1dSwlJj7M2JIpVAjsezwLSzQoPmwbGOmr2YD6AmsWJIzUDSZChMAIVg
	N7vTrDWHXglsQrN6qOn7OyBZqXycgQlfrQ+I1ibCf8a5L3UIWGKlyka8i+C+jPlripJW6GycMo2
	04V6iW9XUybKjUYnWr3jCpcnV4nk=
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr1499650685a.13.1797871036718;
        Mon, 21 Dec 2026 08:37:16 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:16 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] iommufd: Fix dirty tracking across DMABUF areas
Date: Tue, 22 Dec 2026 00:37:00 +0800
Message-Id: <20261221163702.61407-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

IOMMUFD dirty tracking can race with DMABUF revocation and read a
freed page-table page. Skip active and revoked DMABUF areas while
tracking adjacent RAM and checking for holes.

Patch 1 targets for-rc and stands alone for stable (v6.19 through
v7.4). Patch 2 adds a sequential regression test. It can follow
patch 1 in for-rc or wait until for-next contains the fix.

On next-20261217 (4ec6bc80cce1) under QEMU/KVM, the new test failed
without patch 1 and passed with it in all three mock domain variants;
the no-domain variant skips as expected. With both patches, iommufd
had 244 passes, 6 skips, and 0 failures, and all 8 iommufd_fail_nth
tests passed. Physical VFIO PCI devices and Arm IOMMUs were not
tested.

I found this race during AI-assisted review of IOMMUFD dirty
tracking and used AI tools including Codex to draft and review the
fix, the selftest, and the patch descriptions.

I will send the concurrent verification test and KASAN logs privately.

Jingbo Fan (2):
  iommufd: Skip DMABUF areas during dirty tracking
  iommufd/selftest: Test dirty tracking for DMABUF areas

 drivers/iommu/iommufd/io_pagetable.c    |  16 ++-
 tools/testing/selftests/iommu/iommufd.c | 166 ++++++++++++++++++++++++
 2 files changed, 180 insertions(+), 2 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0

