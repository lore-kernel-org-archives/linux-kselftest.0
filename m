Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950237;
	b=G59dUEMMQYtddFd0sUukdBkesbroof5Z03oK88SkovGxpScNS959uu8E307v7OcpBP9i
	 xVpEgj3Sw9gERT5rgOPosn8kWTGTxfUCSs6uqI3iKVQLZ2pXRXxkJBoGan6PgsQNeFIOL
	 BKyT844IuaK0PhzUaeOnCznbBmK9bzq1wB5dnO2/rcIE4HAkTG8C88tBUB+H+0Th/e9+G
	 tvwee0J0D+kWpbNuSiukO5dxoj0QwgDp1aKnCrdz3KUxXgQX/mILVDwzaRmmnzj3sC667
	 ldnEIi86gkjah2hbpyOZrjuZmmEPvoSNg4Osl1nBIcq95O6GJZhH/BNwuARWNsoWdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
	b=zIJ3tte2t2X4sxwMyatxDi3uOBP9T1MLrkNu97CcZaSqE6xBV/8nPbuVCQoiPscfNXUn
	 H97egMPS+gsFzgigArwF7Tq5H6HZ0lQJ8VFxWG8R8YfGAfADcU2QClfTLtQvgoeu4pS0f
	 Fth7i+ph3WYwnKLkssRewxiwKWgJeCjG3+Rigrn+nT+Vd4eQ5+E/mEIIKNhhI2piwcuxl
	 cYTDplc84+ges6RhSp1tyDE8luAxWBz9azoNSjIiv2B6Ttd/l8+MPGvD5d8xBqpYsIqhD
	 uMAb+pi1rwh0PcD10UXxnQBYFpEuh8JBwvvZfkO0OWntXFhAoJyio+zXibk0ZNa3nAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+ThHY2H;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9053D606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9053D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+ThHY2H
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so1775269eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950236; x=1798555036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=s+ThHY2HVNyNXscz2nfeHllAfrvJXS7jVL8NRwrlm7t/43V5iVfMV6JUfOgIcasJcN
         bvafx5M2FGkQjrPtvMkquXeDRbHm7m71rNu6fjd3r7jHWayWxtD0V71/xOoFb74lcirh
         AUbfLIr8CRPzcFdFjfxvy22fxZZGdODLhYkyquNeKZ39uA9RstPkLnZ7gxqdzcFVBIBz
         NTqXPctb4WLup/k+skTgiQduzrhRPmKTuUn9CJZ/fYWLa74iiC0oeR7PTXhN4kU8iLju
         t5JBf8TG7ZRXpuerZLLJHMsid5j75c+6/Y8uPKJTZTTdS0UmCqO1tmwUQazD30v8IBXh
         N4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950236; x=1798555036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=XNQ3AmeRxaFangL9vmQWAEzYm2tWa3CCXUN5Yow46CavBLafdhjPgMeiSioOwsAEWL
         HsidvSJJBnJCBOk6KB/3cJ6bdH3vHsPdKND1aApHtMYZ59wK3LcVlF11E1VGgh4CAAMw
         eQvrgvByMksqW5xNq2p0KaAWwy/Y8JIVh8flB49U4nwuExQK9aRDcG1UN/kE8l/mDMmn
         wJSjw1MCM33hDAOAnIKT0i2kHpx2RxEtju+NFbVg8qcAKszKR5y/P2PKFH73VlMW2T4x
         A3IyWaSLIN+BzhXI672sQer/QVb/bRwK8848i2CbYgDZ2vilOcPlSCwcEzKnoRLclC42
         mbdw==
X-Forwarded-Encrypted: i=1; AL+hErHvOKSL4ArqNM+n2r3FHzWSlkJggyFOKKLmzfg1+V64WzmEyuA2zTB/Izf0h1VSxoOayip7Rt9UPfCUQIim5Fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOsAEp1oLGrZzH8K01IG/PixCG+nIHATO9G2mCkQXdJTlidL/z
	q+ssZ0oDqYRIXzLQi7P1ebP80+coO363wqasKREBhAY5isIfaWO7lHyN
X-Gm-Gg: AZFdTZcIclNjgndJAiSQXYNNd0OxscDOVGaTq6/IOkpAFMWkIB2ETK47gAh1PJoQwsy
	U5suMcGXx0sfn9XVkUENOHeTOdyl3Blw/twjs0XpfigSldyLlQ/+V0v3nLH0h2CyQZxH+5VcjUP
	Z+RP1Qlip1bRh9phxWqVT5DVG32IMpT9wA9Uem1Rwv/bGuB+QftHn9A2NyUSzd/YjgCNuMF3MF+
	RWSwQ3iH2kCiAQKK2EVO/DsUmJRhPKK41CjALNBRDTodFNjCfw5ZbLm9eCNV7OZ2KJY5hs9lYUQ
	OrLJxVfF43qHL5L0GocIZXe54eHEf+K/AFYoYDllHJAkU+b2HCrrQJO1EV92+t0JFrUhoYftB1r
	a2BZrsED+okHYeEU6YEu2Dk1n8v/3ab4OaCYwHL7aQs+zgNhNMYAFLNmfoEnl89P10BuS96P0Sw
	+ATGh7nOl/o0l1SId41ZMrKNrCQ01heFr26kb+PDWWm5Zz4QyussTu5wdTXasGws6vFOEw2Svy5
	Q/LwPeECksGzu+36ZJKcniaa+Wy1MEf8kJKAuu/XO2i9/IXEWWUHv5RA3nQspBK4rwBNWBBEn8X
	77vU+ZrJNJb9gYXUZs5Qg8/1ghgg1MEa9ioXlpxKpzEahESWbAwYkt7Z1hnrjZodsRpBSiuZnf4
	zguQ=
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr3171311eec.27.1797950235294;
        Tue, 22 Dec 2026 06:37:15 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:14 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 0/2] hugetlb: fix UFFDIO_COPY vs mmap() reservation race
Date: Tue, 22 Dec 2026 22:36:46 +0800
Message-Id: <20261222143648.13115-1-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes a reservation loss bug in hugetlb when a failing
UFFDIO_COPY into a shared VM_NORESERVE mapping races with a concurrent
mmap(MAP_SHARED) on the same file, and adds a selftest reproducer.

Patch 1 skips the initial real folio allocation for shared VM_NORESERVE
mappings on the UFFDIO_COPY missing-page path so resv_map is not mutated
and later rolled back under fault/inode locks. Patch 2 adds
hugetlb_uffd_resv_race under selftests/mm.

Tested on aarch64 with 2 free hugepages over 200000 iterations.

tom (2):
  mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
  selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test

 mm/hugetlb.c                                  |  25 +++
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 4 files changed, 215 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

-- 
2.34.1

