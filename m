Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773413;
	b=14KMDiBbtnPA+yn0Sb91AGWqS7WqrOzBiXaZn7ybTqCxlk+fkeJPayuxs9NggwkMkQdC
	 GIRnSNo0BpwhEH5/nfC6WTWl6nBCEBBb0qxvoUZeX5UeloeRbB4Kq4GHtVn07KH0tTBQu
	 iWIlFx/YSAx1Rkn9U4EhE0BPoXc75XkQFwZHl1tUquJSlOsofkt7sxnm6SItOslsFWwkn
	 G4sFiVU0O2ScEBmHdTHWjZmO8XLH69Q4oBgcyBdsf8h9kNPbA8gIgL5Lzl8ILjGl8DDjZ
	 HoqNOq9mTEJSB/02mznzZ8IXuyPSzOAio/i2YPoC+Xa87IYmT+X7W6vwuAoLUZQ3mYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=nZIdKM31mWTr5sorbr/KEXvuR/fVa+d04LvaTQdOFcYmzoSxBWSlbFO/LJtKgpZNaECu
	 k33Woa8bsU8oYKQ2ixq8Q7lFf/65j/7XT2f2miCuDx72SvxaU3OV4nlUgdYff1AtD3yB8
	 vCviUyr/IlPIPz8KZ9I4Xg2qt1oiXsjd5/jvm6IZs1bQrCt8VcIF36PFvEXeZF4cXc7x7
	 kAd+9qLZL7jSKxpNsFSf1JzNtg8kkcbla561y1biy8wTyNhqXWqOZldH4I5TRcUiw5IUI
	 rtzTd2H8by3e/2WUjqULmfcdNpcnrV0LfHPYTDhgzeOJ9z6lIpDyqPUxbI4B/Z+uIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pvpcl4I/";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE8A606A695
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 23:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE8A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvpcl4I/
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso437691b6e.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 15:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773412; x=1797378212; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=pvpcl4I/KDhRJ1iUOd1j0AFsar09+TGbLk+99Im/vzCM5SJNjaz5QZtVaakkEWmr55
         m3TQz5+hHmForjOC9UBhABUFyBqmH0UYUUDT0CIrnmg6G/U2M6wt20OMRH9qiEtvZP6S
         3SsIzcLIv5NKoIugHst5nuXYhrC9RvPfL+xfw2XcvUKhDki9X1ZI4d1fFwJFfZq8hcWc
         UbbiY+0ZUy91eAp3lLWPhzn+UhPmKBl+LbgRRGLDs66lxBTgf9jw39LTTkIvvRpmCGNR
         lX05c4ng6VQpvEoWfWycJ3C6jQfchfM4r6zpQRD09b7Li86PSYTyczSsomCoFPZsg1Bl
         XHiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773412; x=1797378212;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=I+YqU38avp73aGcoZ2zzBcelH9p6657DQcGjLF180vd7lcnMQWIbdiYu7PhUHyZ6w0
         RJuJZparazzlC+HTy84l5XL4JryavkogRCA6ojoofBgC9HCkAme7ce+97V4S5Wh1Pnbi
         88BAtFq6Gg47Tt/d4PKAdmhspYLPfX885AVg2BkjTqn7KcxGpORRlgjgls9wjEzmrS+h
         5ETHEPqCY0iNcilblHGmCuFquK54pRl0l19ibMO/C0NR7juuZJIKQ/xxOKzDEEfXPTCu
         u5+5Aj2iSRdt783GX/TRXpvsbpbvQ+5JEsvUAldI+lziYPCjb7y5cbb7v3dh3Bi9No6V
         mRpQ==
X-Forwarded-Encrypted: i=1; AL+hErFxZUK5qXYkgP6fO5Yjf2YOrtyqsvVVac8S8Y7HgzeZzkFjGEw1SShbOQ67Y9WEW+2bxdWmRauIefT4Gh9mqdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aejIXJTFmpVSodcy+VpwPh9YPWDq9n3ij1CIr8GEaGVacMAhN
	LSt5pMrjypyuJt4RKJdvIBV21k0zq8IdoYINTYg3FL4i14BpgA5WWv34Sb60jAYMgJeU3k8QLCI
	atrhbHw==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c121:b0:577:2888:47b3
 with SMTP id 5614622812f47-57f93eff606mr638011b6e.44.1796773411979; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:22 +0000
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
Message-ID: <20261208234322.886919-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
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
2.56.1.987.g2ec0ab4260-goog

