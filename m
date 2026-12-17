Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541130;
	b=XLjN6qc4Y7LItiVzD+YY3k3z/P+dp141iKgrgg4db9d23QvbrsrJzRrxZ22cfPV10Isw
	 P2pTCsUNkgnnSUH2OHIykD4LW+DY68IvnhHWJR1xU9pc7/ilzm94yiLe39Hq2/Ys5gfTH
	 2TqWc5kdIlcA/KYHOSOtiAJq/py0cZOrsWQocA55dhmSS7gXlw5jYCEFB8n/Y8DIGj8Vx
	 9KUMSaaEr21DPIvWo6oBaAnXgDmd2UkPnir0AxF+UxqqiLgNV+s6S7xNmAEY3P5HD/Ndq
	 YTbjVZ+Bm93q5KsvycJL2kUTXG9pJjjjsn/PsNeXjwrD3Bvt2moHhFdqzvVoaF5BOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
	b=S4P9SV718h/gJFiNKNAunS1v70mAk86+Su5WAxd6Lr2/ZyijKE3AI3bjTUBCKgRGPbce
	 LTCWTtKO7OHHxp0fP/toaTEmB0vcFuEIGKpDXDnxFP9RnoEldr5joJBxMnihE6Bq3pauQ
	 PLgUC57M1JZ3f7yS9KAtjLumX85RNR9OJ0YHl2wcx99vWWISztt/i2u/oNu5VHyNBarTx
	 kY6n8DmOlTbYZacEP55MwAEa1y0+AGzypcNKHRjtbN0wnRnYvay0GluW3JLhb4kvXEqhV
	 Fq3IsRieFCeN0GeXyHdcZ+m5n1FGtxJChLwFs9n8m8VFFGfSyVeTC/3YPgRxqVFA07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfZ1d6tw;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CD6606A32C
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CD6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfZ1d6tw
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-67a1a96329cso370492d50.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541129; x=1798145929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=PfZ1d6twXWh9qRl8JlTn126SgwXHDKoqUApiXl59JynA/u9582hyoajKqhxOGrnWbu
         T9KFJplHmtayJRO2PYgzSpsKOB9OEG2DPzG4J5jGGMYcHzJ7kIdfeYdJEo+aVMrKW4l1
         AyLXe96jsnBfHHiRYOfVTMuAqIhupybiK216DFzTmak3DrrUGaelHFulPuKdbC7o6gzU
         e7ihhCtuoHMln4isTrkYkYMe6pp+nb2aj7uiaf6zcjOlwqvY+1CFQEboM57sXAbN4BW3
         zQs8BE1KxkouHvLqNI6jwBij9CDZEy899ohP2svYNp9+c9mMWUk6Pl8qnIKQjHp1+29q
         ++fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541129; x=1798145929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=P/MT1kY/8a5KmTFT2PlpjiCzQRoK91yMApg1QW95/xq78pYHEDS1KSzOJHT6F1vrq8
         gzOy39D6nNPCvR8TopF4kDnYJyCFd9o5OggbMJ/B7IGXcSN9zkKTSqqnGUheE1IOGxxY
         hcu7kDgXOVgBzUJiFsIFPLFGmZ8LAh2J06hOSkttAvDmeYQmQ6m1wpqcREgX5U4tN3zR
         u5LrQ7imSFpfLEL75mnCnRB5HRx0a3nOq3VPIpwuiOfGupQYaWPZffG+XRI6UHvBmToJ
         cmHaT1ThhyZWFYorfwuJ0u00k6wxvBBOMghi8vDICn4Q2QGIJThuuSGsvWGuWEAjEd7M
         m/Ww==
X-Forwarded-Encrypted: i=1; AL+hErGMo4Qes95YzQWQWkbl3RyX10/+bSqOTHIMGFTXFtlL7Fc9iI5qOXKnJFGNsRrktcKW7NtskToFDUK3d3OV5Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx5eDIrgLzOypc0K7iKE5064WCrvm4KgG/Op4hhAjJoCy2nZ9g
	iyjwiXMh5EJsCfcqUIfmPOZjgS1+g3CyU6GEuygo4fOnnpexWdIQfbU=
X-Gm-Gg: AZFdTZeJFzI2o11USDp33nbSoitz9gkq/MRV8smbtC9SnzU3m9kYG4mn9l1+WSbxD+W
	A7fPZ9o9K3H0YFgev/DYIEP8KEGLcGbV5vDsQEzzzwTOy/20C+D/9+QTx4ouxebvKUjNKkRz8Ol
	o1oCTKpn6FGRD+nt/zFuWOsSslrzukMLiazI4WY3twddy27U5hg5Vva7yQCFp1AdKXGci0hy7Av
	h6j0AK9QyqCgZ2mDNnfuORZ97Ck1IHN5OzljiIObjALbI1Sp4W3sEPtgPKXrkyy+NA/TQS4xED5
	AFlwcVwZseUCIQGqMm7JGKJ4VSkZPpxOTX1d9uI9SIJ+mdZ30KwVz4JGfO+b5AsExFmoq+uPIQp
	A6Fls+zXlaBNn1iSthWazCVnMSvcwdacznpYsQ0KxzApDAXmktisaSHFsnLZRXT7UP2qrww1jlF
	bXkXUNEIbaB4z0Wkb9u/F2z7P7J1iRbYIMflBxnjEaU+vjGxORL822pZuhxHdDkhKCdmQO2COgr
	vt5/KdF6xgQruxfRV7R7dflE4dBosztJAS8t7K5jD8tSoURU8j90thv5WGp9xFWUZmvgqO3uwwD
	Frn4QGVMuDZGC0WqBJj5EIVthCoBmkLYpTEhDN8LGifydvzFErQXsL4YNHu2u9uNl3N88zVN5Xn
	UEisHyVFTjKv+12i9DOU0Ai1clqGC4NqJpQym4YU=
X-Received: by 2002:a05:690e:4792:20b0:67b:efba:9b8c with SMTP id 956f58d0204a3-680bd5cf777mr884736d50.90.1797541129416;
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 12:58:43 -0800
Message-ID: <20261217205845.42772-3-ravis.opensrc@gmail.com>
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

Report submission accepts ranges whose end is not greater than their
start.  These do not describe a nonempty interval, yet consume queue
entries.  The manual sysfs producer does not validate their ordering.

Reject such reports with -EINVAL before stamping their time or taking
the queue lock.  A range starting at zero with a greater end remains
valid; this check does not validate physical address resolution.

Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
producer, an equal [start, start) range, or an inverted range is
expected to fail, and verify submission succeeds once addr_start <
addr_end is set.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c                        |  3 +++
 tools/testing/selftests/damon/sysfs.sh | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a80fd1425d94..9e3dfbc54753 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2378,6 +2378,9 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	int lock_old_val;
 
+	if (report->addr_range.end <= report->addr_range.start)
+		return -EINVAL;
+
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 8a090b73c4e1..d18fff859356 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -520,8 +520,8 @@ test_producer()
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "submit" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
 	ensure_write_fail "$producer_dir/producer_state" "foo" "invalid input"
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
@@ -533,6 +533,16 @@ test_producer()
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
 	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
 	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
+	ensure_write_succ "$producer_dir/addr_end" 122 "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"inverted range"
+	ensure_write_succ "$producer_dir/addr_end" 456 "valid input"
+	ensure_write_succ "$producer_dir/producer_state" "submit" \
+		"valid input"
+	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
 }
 
 test_producers()
-- 
2.56.1

