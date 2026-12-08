Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773411;
	b=JFi9ZHsNic9ctAgVWckXCTRz+/ntMLW/NxzmYYu3smpLThsFngyWrjev/X+TIx93oAnM
	 5dwiwbSBNOuqebSHCMHmIqIAzmCG4RU7H9hpOZjQ6pDAA/RhAzWG3G61G8cL+30xQ7mXm
	 zmix0gkQAcZlyPgJF0YSIgoPQidqaR3MYFjvtC2Se8pq+cJm8WSEbz+OBuCesT4Zu/s7i
	 BID8colWs9564YeQw5GsgZXQVNrPBgBeFCwP6V+4OwSIzUePzMEKZBDsDxc9Sf/B+CqLK
	 Y/lZZJXlO2YXd35SVEOOwoh+cFWA15I3er7qsjv5QY0KNRzm2KP4J99duznQ4z7fetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
	b=CMe0W5SDXyAmA/zLKcZnB5AorVvNyqpS5dHqmSRRB87544NaHHE3nOfMKjoeMGwMwPTn
	 M+lHDUeNmFTyPttOddXvx8zFYol/u51bIgy6G0onX/tSThJY53lVDUcpO40JXMao3i0aO
	 5d7mst4wIzyh8MPLqznUfApO/xyF5xnIjVofae5u0bqBV49fCpP40LL6zMqQCVQHYyZVd
	 wZWEfg0WAqWhI1xjJtmS8LmRbbrcCSQM4uQHjxYs7Y5giHzpDiyO9oFLtX2CF6HaIqn2i
	 QrPpvILj4asG3LERpb+/q4mhJXJFIZOho3vmynD4+Z5AVeVrLlnG1hhvERn7aAmCYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=arcYcavJ;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85813606A336
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 23:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85813606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=arcYcavJ
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-571bc0b66d7so305523b6e.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 15:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773410; x=1797378210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=arcYcavJX89yd7pzrQ87m1xQxbI20nTASrzLAaKTFJLqkZM2sd8PXBOpOQUcoKtiwv
         Ic7kDP2Qt7qdnXGXGD6KnO94+hi0U6qLQIH+S9toNNi7KfN7UFWc4iZ9WBSfJv6nB5zv
         h/xHYLcKVnPR5u+nJancZunBWFC9c87iSLTKCqm4tLlntwRz2d/leX3mFMZJxy0rTQ0I
         N+nwtrZyxVAvV+CfUekcL4u1gJWkgsjgjnhysmRNLLnjQy9GjJVnnfcSVgpjqy5J9yYv
         wAUyOjWBCeiZpJVz7bd6CIQIffRmKjJVGilPKuQBkrXw+eRrhqkWFGaM3H0g+8bMU8Fj
         ww5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773410; x=1797378210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=dCkneSeTOF6/aHoejXmQ7nbSEwytzI4Q/pFDAom8QSpDEvkMGPPnkntsg0K/7Y9w/+
         h/FY3uTvUKvBsxHaXTWEUvI+4SpI+pMpoKL5zjRoSRKpEzj/Gx3fo3c31LTtCDZdkbRj
         5e5mHRuLs/JexnZ1/rywCQI9Nk8hE0d4qspQAn9E2x0W+jCXYEqnbhazcIhvz5jlCk7H
         /6Pc54nC5euRgyrn9HfwZfu+lu1N+8tPl3n/CRot1ivyY2XdbGn/y2Tnyt3K/Sj7YKv6
         UkQ8L6mH41mSJayZGM7DVHQn7DbbLFh0dKGuIWwHdH8Izd9EFGs429hAaN9ht26U87AW
         ibBg==
X-Forwarded-Encrypted: i=1; AL+hErECaNKgbsiijbFhbJ3+2LIV5DxG2YFD2sI0U0ZCaSWjbLy504OdaW0FPu4VIY+ITV07UPFx4l2MJfHdXLEhYV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uC/S44dYP/qSSem39K9R5RTlo4NHLvfpCWtX0TCrxlg38rO6P
	A/29JlWX/kV+w6+ztgqYJ0TNVvpEtuG8qCyxxb8gpZ5wDMzrZK0prWtGBUdsps3tKxp1OlguI0x
	Ajg0O/w==
X-Received: from jabiw35.prod.google.com ([2002:a05:6638:8723:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a4:b0:572:d0fb:ae57
 with SMTP id 5614622812f47-57f93d9ec38mr798287b6e.28.1796773410269; Tue, 08
 Dec 2026 15:43:30 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:20 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: prevent VMA merge in softdirty_supported()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Map the test page between two PROT_NONE pages, so that it can't be
merged.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..b15c4fb51129 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -759,18 +759,27 @@ bool check_vmflag_guard(void *addr)
 
 bool softdirty_supported(void)
 {
-	char *addr;
+	char *area, *addr;
 	bool supported = false;
 	const size_t pagesize = getpagesize();
 
+	/*
+	 * Reserve 3 pages with PROT_NONE and map the middle page, so that it
+	 * can't be merged with an adjacent VMA.
+	 */
+	area = mmap(NULL, 3 * pagesize, PROT_NONE,
+		    MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	if (area == MAP_FAILED)
+		ksft_exit_fail_msg("mmap failed\n");
+
 	/* New mappings are expected to be marked with VM_SOFTDIRTY (sd). */
-	addr = mmap(0, pagesize, PROT_READ | PROT_WRITE,
-		    MAP_ANONYMOUS | MAP_PRIVATE, 0, 0);
+	addr = mmap(area + pagesize, pagesize, PROT_READ | PROT_WRITE,
+		    MAP_ANONYMOUS | MAP_PRIVATE | MAP_FIXED, -1, 0);
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
 	supported = check_vmflag(addr, "sd");
-	munmap(addr, pagesize);
+	munmap(area, 3 * pagesize);
 	return supported;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

