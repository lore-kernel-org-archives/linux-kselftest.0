Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470604;
	b=pEuIq6G1YLtFOAcbLnYgK0krBCmII0SRXYjhPvsQM130Qx9ScWBeKBuzFRMe7POO+SoD
	 h0o8d2yqf8A/c38MfYVs+WRc4rqWp2NLjbyqSB65Nocd8BwXwMcdbqpN1Ti2bwtnsWpid
	 Ma5l656Sv6cH9uAfDBycrtXpjnKt9Q2O3SzMUZXDgcdJGj0oqvD2tfV+DvUaf4s/A2dAT
	 2c8/OjfHPqgCbcdTO+V9asniWv2LZzy4KEuwvOj87lkujWSN8bsx65U/FREHBYvoc/zyh
	 DPvX1hzgKKgQDmDJy8pkhfjFhlk4gjC+vjG/kgNCAccqDq4rfjE67KfS/j6ce/5c0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
	b=vxL1hgeJfMrfEMgZAVY/49I3ED8xy9WWebIRjVZ3dpD84RVsNFGjzZa5u2irKuRqnoqV
	 mgHx/ptIClEmi8rabXI7jd5t2Do5kRBUy4EXGeAsvuSZDybFzZ6iOIhhxpSMcRRoHZXMn
	 3Y4dtPPbUpbQttKIDKDfMDvcmnsBREVtbPTZNDsjdVFBKBrjcv7B8ZnR1tSdONEWeqMBG
	 18NMNuoMc7op/QsUK8YzCcTlKBoUWEDGhYmILyAaspvcVNJl+RuX/tmLcFPfSUw7eWc83
	 pgP88GLKK2CLvkg5BKHvmFSGl7NzVBOc9g9INGF71XYaQNJX2dGxcADzlxabxpstCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqIwC5zD;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54186606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54186606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqIwC5zD
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so333207b6e.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470602; x=1798075402; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=TqIwC5zDo4HxNel7HHJBuQd0yanIZmBQdJVfI+rpWe++/KOFfStXfyKxac1BFh0v94
         wn5oVLobq6pIh79l1lattRbHs2z0CKCcyLsUlLzk8c2xvGN1ttuMa1JMCGbu9139Nf36
         5gM+ckrxaruSr4RDzEZuvlUeqNIPgWKZHHeTuQp3YRoqaNkfRaLvPY1kYcvNfX+YakKj
         TWqOjf68QGIsxrsbDIJ+BeO0PrVKvyQ6vuSCfs+q2J5zk3/gMMS7NkuBj8koWUv5DqJV
         braY1yd4+6y/wyg9ZIWITFm+5W7Yjrn5YnvkP2zULz6bcjQ3k8Ww5jhhfr9d9houxICu
         w10Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470602; x=1798075402;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=HzW+PXvOSTQUHTEyAfF8O9fSQRZLoJ5pWr5PR3PWLmTJmKb8BZw6Kdgn967A67e8WS
         lZhwQa/CX5jfga2mbWspElHxfFXBvfQxc4GwlVJIGXGY1ph4UIoz4XHQZqaY3J67bwUv
         IdpPi+swydd/dNoXGrsO3hZUOuZXgVhKNhDZE5cV9rti4jF4Ve2XEukNSHn2hFJzX86U
         /J+MOtc7JLx30B6uqvhtiloosnr+N4CqWMD7urdxYHYlgtHNQ7Pr9IGTzt3ZmjDrJAGF
         SapuB3xtTDqK3VvGhieiOezUBuqEZO8xEnnjhWfmqPVLYpUmIy6i4/hhLQRRUgz9thnJ
         WHIw==
X-Forwarded-Encrypted: i=1; AL+hErHEUPXgr8ACIxQuflv/QjemHfSNYHFHi7Y+1S+Wu/jyhCz4LotwS9Xck/n34IeNspGmUAI0P5ompLKrxhoFg4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtqP/MwWbo6msD54PKaOa7Xsv1SkUj1FqToxkTp0pG9cbZEAol
	YWPvE4ADJiWpsgWHuhq+28OhUo7dpsxB4nqM91/EbbaNUbXwOm8Mj9DEWJpPxkvLl+TkVN6tGyJ
	5PV3Grg==
X-Received: from jabh5.prod.google.com ([2002:a05:6638:c305:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1512:b0:57f:56ad:54ba
 with SMTP id 5614622812f47-5827255b5f3mr174105b6e.25.1797470602162; Wed, 16
 Dec 2026 17:23:22 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:06 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_softdirty() expects a range to stay clean after MADV_POPULATE_READ.

With THP enabled and transparent_hugepage/use_zero_page set to 0, a read
fault on the range allocates a new PMD THP instead of mapping the huge
zero folio. The new PMD is mapped dirty, and on x86 pmd_mkdirty() also
sets the soft-dirty bit, so the test fails.

Disable THP for the test range with MADV_NOHUGEPAGE, so that
MADV_POPULATE_READ maps the shared zeropage.

Fixes: e5bfac53e310 ("selftests/vm: add test for MADV_POPULATE_(READ|WRITE)")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/madv_populate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/mm/madv_populate.c b/tools/testing/selftests/mm/madv_populate.c
index 7fce5d0b622b..84b374cab70f 100644
--- a/tools/testing/selftests/mm/madv_populate.c
+++ b/tools/testing/selftests/mm/madv_populate.c
@@ -244,6 +244,13 @@ static void test_softdirty(void)
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
+	/*
+	 * Disable THP, so that MADV_POPULATE_READ maps the shared zeropage
+	 * rather than allocating a writable, soft-dirty PMD THP when
+	 * /sys/kernel/mm/transparent_hugepage/use_zero_page is 0.
+	 */
+	madvise(addr, SIZE, MADV_NOHUGEPAGE);
+
 	/* Clear any softdirty bits. */
 	clear_softdirty();
 	ksft_test_result(range_is_not_softdirty(addr, SIZE),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

