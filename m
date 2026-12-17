Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541133;
	b=FhyGFUxf9mIFw0Rlx7dFtyGyIbgt5ukdtcvlGMvw3F/5lV477YG8kZcGLLyZfO+KBAiF
	 B9HpryCeFlPqqoFOzZg4BDT/BEEBSAs1MxeY2N4v4nBT+Hl02wPPw7WgAX+E/nABi8d6V
	 YJGrwsNdoe4oL1CaAzxByfxVMfflgNB2Pg+J8D0TMqf80opki6sEEaCOjhVbicjfcEQIB
	 83lMldxvqRdU4MTa8HXt1iMcA6IfhVtyoijb715ZXT6uUDQjTmERkUAwpujUAmIxtxkK1
	 Mk1HBan9we98oMEdTkksY+zb/ggVRduEusGQ5NSM+08TpKISUlEsfowDjvds7oljfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
	b=VBgWfbpW1vuQz8hmGMPoxdDkyLOLc+zPwwt7A6irpt/hFXCD1C9vkALVU/mmVYGsaoN7
	 Yt/JEWPmZer3sghGhybddxvR2sIfpO1EnrAhnnTa61WsVM6V2PBTLnIMn08l5moqLvf4F
	 U6GtKgXWxMM0Y5THfMA6NYTut/2NYyQdbx4Fk3xeoYaF/s6JW4msT0v0MwR8ORwvJaepu
	 CjXDC4pI3yTNdnKCm/fPBzFXXW94bs0Bw+rKN4IoZ15wWBgiwQEaTtComAlrF5QDaMJxh
	 pOy1AZx1/dtat1AdcCTLrLFrv2lQgLfXGZXQyuN1cnLWCeaFGqaEsrPNoRYpLiXmRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRrrt8pv;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD90D606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD90D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRrrt8pv
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso2962037b3.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541132; x=1798145932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=GRrrt8pvbPG/QHMgBDRUlayAkH5xf32iQ8KJuFdmHQjyYOOMNRGXKsYzzRGkQx/4LD
         ht9qapsRn/BffUbfeUaRG3TKHlXYdmTJydg9etEtPtegQn1XiL/zf9EpbHFwNJOF94kH
         21v3VB+Zmxc3HrDk9RXQ4As7oj6aAHA4FQSk07mULFJtxU1PDWvUmaC3i86uIaqws2Jy
         wwnPXwqUrYLLXVvm/GFimsDVsOoSio8mmEzLeVRMg4FOrBCXPWcfUxz+3cs7VlbWTz/j
         U3iDqXdYKufig05RVqvUw7FWWVlGiTeBzyp47kljKuKPwh/GBs7SQR6kfphRVGKL1bW3
         0sOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541132; x=1798145932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=nSgx1DIXhtk+WnGJWOjlZiHlQ5yw7Wx1PFaI4CMigzr5PjqzBPXVNs56pFA/fHW+8S
         JrKR5RrfW5Lj6dMUUEVI+JFaLwRs6w32fKrbrJyqvqb8rFu8TJ5OU9T5ydp2PpBB0nxX
         dmUU5g+NJapd0LKzq9Nirs5Gjt6um429rapzHBf7W9d7E0V5qbZePWLIf65oMsjBffRB
         7mmppz2IdkW/KQgTNbJPw07V0GQH2CuN5KO0B18XEn805gCVjNmBIIYYXBB06zq+C2Qt
         fwsvK9z8Mt9wMhVsDn8NrGarernkiLT1kk8SxIWuNEx4Vp/afeXANTxiUfzLQ3WuCcb3
         YqNQ==
X-Forwarded-Encrypted: i=1; AL+hErGd95veMW2PCjSsAbS4NkJ487gbxporIyao0IgruzF93psBMcokU5eYJljzK80MJ8gGnoug4M0bIk+XKqPOCXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF61bw+zUsUEIrzFF6rXyplrxNE0QWTat5N2r59P1BQJWTxooZe
	w3+FxteAFvbkdd1vXpF9VbcwlTYp4SgQO7c9QhDSjZ9TbcXoi8NV4ng=
X-Gm-Gg: AZFdTZcmIirO4Ya4fAHwOPF+V0ztpyQDYYnGYgLfRXYdh0C6jbNStFlDDvz+Ax3Ogdq
	d2hBRFZGba8gGMCpzIbAinq/PcS6l6mAX69BynXsdxugvYBdebqIL52doI56VMwiog/x++5BtHN
	SHf/jzKCyPQWzyAsxe+3wZod2wAqvrZxVWTXJaw6dmyXhV3iPZWmt8Wteh8nD7VNvV9ytzFaNHR
	cHv/ojv76Rv4LJi/tCI7YJNI9yZM7rPi/6O0RevVtTV287FqC5Hq2buftm0ZmucXFepcmZCVA+1
	QEF5LxhyYVijukz+Wwy39HowMxHINWbD6i3osU+GzcFsDtlEsqmOByNNIu5rLs+bbzAkwfkB5TM
	RlNKbcD6RQYwBTX1+SfAEPsA0QU/BmNcXbuV+XUWCbpiEcFA8j3xf0oiYNcdMAIpsPsWbPq9D2M
	IsOU5r6YMq7IvXXfMw8mRvB+t5+kx3KqNMqcwOvO5et1hS9oZnYMOuxSt3HG33M/qBAQeP2ZJKM
	nbQZG1JApzcZnD3Q8Neh/IVikkE0X8RMkPqq0wkCNTABnKXTOn8FvTGawHn+nC2cd5bNnnt38Dj
	ciOGGsQdi8Lb3nXDvAxb/4E3mVLSD2L8AIlKWmRSM/36w4nRPbvMaXnNj4v5AmOqPnQDL7JccqE
	7Yc5PAuBazcd3pD8f1Q==
X-Received: by 2002:a05:690e:4007:b0:680:c218:7d7a with SMTP id 956f58d0204a3-680c2187faamr1085886d50.8.1797541131915;
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 12:58:45 -0800
Message-ID: <20261217205845.42772-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

The report queue currently has no KUnit coverage for range validation,
timestamp cutoffs, ring wraparound, or busy-submission accounting.

Add damon_test_report_reject_ranges() to verify public API rejection of
empty and inverted ranges without altering timestamps, and
damon_test_report_queue() using a private four-entry queue to verify
zero-based ranges, timestamp cutoffs, ring-wrap replacement, and -EBUSY
drop accounting under a deterministically held lock.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 72 +++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index e7cef4792923..ed5efa05233c 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2537,6 +2537,76 @@ static void damon_test_call(struct kunit *test)
 	damon_destroy_ctx(ctx);
 }
 
+static void damon_test_report_reject_ranges(struct kunit *test)
+{
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 2, .end = 2 },
+		.jiffies = 123,
+	};
+
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	report.addr_range.end = 1;
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	KUNIT_EXPECT_EQ(test, report.jiffies, 123UL);
+}
+
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report reports[4] = {};
+	struct damon_report_queue queue = {
+		.lock = ATOMIC_INIT(0),
+		.drops = ATOMIC_LONG_INIT(0),
+		.size = ARRAY_SIZE(reports),
+		.reports = reports,
+	};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	unsigned long first_jiffies, last_jiffies;
+	unsigned int i;
+
+	KUNIT_ASSERT_EQ(test, damon_report_queue_submit(&queue, &report), 0);
+	first_jiffies = report.jiffies;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &first, first_jiffies));
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first,
+						    first_jiffies + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_report_queue_submit(&queue, &report), 0);
+	}
+	last_jiffies = report.jiffies;
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first, first_jiffies));
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &report.addr_range,
+						   last_jiffies));
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 0L);
+
+	/* A private queue models a held lock without disturbing producers. */
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EBUSY);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	report.addr_range.end = report.addr_range.start;
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2583,6 +2653,8 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_last_region_quota_reset),
 	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
 	KUNIT_CASE(damon_test_call),
+	KUNIT_CASE(damon_test_report_reject_ranges),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 
-- 
2.56.1

