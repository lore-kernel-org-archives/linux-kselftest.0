Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795442;
	b=oKN9Ks2Wg/5V6C+L/qJxSzFdVKccE1eNfxy4z4UuQvJzKHBFeXtGaUS/uS8vaji6YPaX
	 q2U12DlhMoAwz16xzYCBDiN1jXXqkTP8QfQOORQRTHVOzuNndUWew5rlM+9NmWPBkyD6u
	 iUTBvpv7J/Siet2D/c1L/PlAI+mpyuzefhB2y+vRVPIuQTue2//PQ0ua8deI3WhJv3pkk
	 2RkAC4xOS+rt/lbMvUNec77RGKlm+u4nSm5vreJe9n+NFx875Y0iQn2y7fHIKyEkS6ZHM
	 VBjW1qG+G6LHkNwhguJf5GELvOAWxklW4oHd8ZhRH35a+U5T8TgnovyhT5+WW9gfOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
	b=W+LtVuejyWDbwRJKrEKhz3oOwqtlEqrgssyhoQcwU9Z55I5sVEydkYlaVzqY1yHb1hc7
	 BktYj7SPBYWMxZVA5fW/lCn5a6Etsq7Vdalmok2jrzT4R7jPG1fm1nEssC48pu7LnGAah
	 X6w7djm1x3J/bxq6qtZWVAXXNKS/tGKyGCKpT2sJNuTZPhn38jhQtDBCdZkzrL9Mh5ve8
	 RVSvTKwjpEqlsq1eGOWbKpbR/1vrymjuZVYlyh07xk7JPgMZcnsr5t6pkVQDPQsJBaZqo
	 pCRZ1nPRwa/G7/9P2Sqduq/PvGXgwevwXg6K73TDWjqi6m6lKEshEwndFmAeKVnZOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mhfnx5zr;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E043606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E043606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mhfnx5zr
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso501458d50.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795441; x=1798400241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=mhfnx5zr21o5jgnk3DCBKHMf+nqC9EQ0ulHmT9yyx1pJq4Ll/Tl30ATB5MsSPya095
         QRsWOMk5O+6QTglZrtKJMZAg/SXvHvQEopaz7LNIwmDBvzfuRFycOUAmMnOpFa/e0o+0
         4sY52nVFA2GPMv7O/t+zCg/JE8Vgd4RidI5637azgGQumNj/YuuYeTSoX28NZI8TvtSJ
         gDi85z1wSLfqMp8+P3eSDTNoqM0ur3aZw895lB4YZCOzZbNb+l7mFA1es7TwN8lwUuS2
         1uDuXP2HRSXeUjHY5h/Tscw2kEeGbI3FmXeIalIyd8LOmujtq5LI8Lv3sU6hapqer1Uj
         OIvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795441; x=1798400241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=Z8uqCy3blx2E4HnuTREL9mUZDClapujFGvVE9/AQK2KXkiZEe0Huin3Zyp3II4FTFx
         Zjd8ya1UOxpTAyEra+7pw3l7lOAMk9d9GFehhzb+LmtIBU4NUlBnbdY89S5OrBsZUNUF
         0eCTP5sEafLycKoBNMxTVrz33JDXqsWEijpf4dhz0dOoJ5e48eNWoaPNeNXWXtkTAyHI
         jrLYrxXIHOQVpU+WVXmlOrMInlEJ/RoBzq97z/nRVz+sxQbznaPj7ybRCayTBnNXRbK6
         s3ZNMww0qTMs2qiq0I+92gAhqmz6Z+kGn9Dz16G7Hi3CtXzf4UwuS14ZySUPO69Ltaah
         9N4A==
X-Forwarded-Encrypted: i=1; AL+hErG7jJnsJYo+oL3b9ZZW9mc2FqA8hHbSYalxZYglDDBD9JlLEsfPZpHmX3FgJaPj8p7BiICFIf1gpXmpYM6Dyws=@vger.kernel.org
X-Gm-Message-State: AB4q+uE541KUmgCF2TtmHx0ftuW8WiHKJi7Lp0CYoDpJqVM0my0fsxhF
	hNk8w2MuJ4khHBl4mpggyD3o8ZdXon3oV1OJ9RjxPgS1MWhZAHuhzYA=
X-Gm-Gg: AZFdTZeNHvKrdtP+851NHHlyMSiGXLb2LJsbYvnKQr24Rr6GWvqh4+NWd4oLBkXP73J
	B53K33y4aLbbZyOcEkcUXRAP+D2Zo+NK/d8f22ghftpM1VHztXL8RvcV0Rs2Gg6YLNCz7zbpHfo
	Iqp41kiwGzDxLGTUoi/Ty50yEuBb3jWizocBXVupgzWL9ZPzHxMdP71Schvll2C1qqUxupi4hyd
	vZxAayl2W7H7wu+oUhM8pxay2flIotRtzFmNnrE0NsiJw05n0TZJLKp0VvAPz1P1Ohohk3EfvVh
	RghKzs1wZivKgr3SZ/Te6olv/3CJjQbJyIT0coDx4EAS9w7/TDzL/oCAkHCEb5jPrU2/8LMKODe
	1smpxWcjJkq2BVD7Vplfcq1SLWUXr1/TGgPxAQk7+IyCpMgg/3NhMn958wRVOnJShVK2tvsiqPM
	4EjNMf0pRfvuq8bH6bklJVRMW1njLebSGZE5Ey46b5RrC1s8D6ukmGXVAQVT3CDE4CoNRuT5kCL
	HrP5uU6xXERznDb9KbqL/AplQkypZnpQWOzRlHt1PsKILVK9yG6mq63QyYscHpRh8eu9Gch2PGY
	Mt7xt856EfK/p/VV6/PXZPXD8vnHb0cw1Iv89ox5jhgV5dW9xatlS94PPSq5O2vrLM9EhpL6kPL
	h+A3/PYWIPhWjMuvT+Q==
X-Received: by 2002:a05:690e:1182:b0:680:ccaf:a09e with SMTP id 956f58d0204a3-681d9e7f85dmr1576164d50.45.1797795441343;
        Sun, 20 Dec 2026 11:37:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:20 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 2/2] mm/damon: add KUnit tests for report queue behavior
Date: Sun, 20 Dec 2026 11:37:13 -0800
Message-ID: <20261220193713.65239-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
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

The report queue lacks unit coverage for timestamp cutoffs, ring
wraparound, and busy submissions.

Add a test using a private queue to cover zero-based ranges,
timestamp cutoffs, replacement of the oldest report when the
queue wraps, and -EBUSY under a deterministically held lock.
The private queue avoids interfering with active producers.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 44 +++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index fdc2ac51ccbb..323bb0280404 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2556,6 +2556,49 @@ static void damon_test_phys_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report_queue queue = {};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	struct damon_addr_range *last = &report.addr_range;
+	unsigned long first_at, last_at;
+	unsigned int i;
+
+	queue.reports = kunit_kzalloc(test,
+			4 * sizeof(*queue.reports), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
+	for (i = 0; i < 4; i++)
+		seqcount_init(&queue.reports[i].seq);
+	queue.size = 4;
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report_to(&queue, &report), 0);
+	first_at = report.jiffies;
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_submit_report_to(&queue, &report), 0);
+	}
+	last_at = report.jiffies;
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			last, last_at));
+
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
+			-EBUSY);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2604,6 +2647,7 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_call),
 	KUNIT_CASE(damon_test_phys_addr),
 	KUNIT_CASE(damon_test_phys_addr_over_4g),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 
