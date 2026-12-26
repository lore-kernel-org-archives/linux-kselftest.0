Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290030;
	b=YwQdSerBhUdUZCfr1gCKKI6y4+aaxW52GKKEq0ODehp/SelaEoyVoSAM4/FomdtTJvby
	 i7UzqyZuWss/Eqc1o9uhiECrx+L447gZHlmnrPZY+Q9Ai+GSTbvB8alPQUNC4qLSpUWs/
	 py3obFstlZzKyqw/m6BCT8ZwlemvgwMD+8m5560FU6K5WTnumktKIhIacJjTMv0pwepP7
	 /P62ZhJbCXz9rIwgAzOxzkCNIxBD03OWzSYkKKIN3nOkAoyIYEQeJsMLLsfg4WAEzQuhA
	 NmuDpVDH6hkEzg7nkB/6wDRy7XphzTt/tL7ZPCcknYBnDdsjht1D3Vg1i96TQpe/rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
	b=hkGysA6fCGJXrgpLjfgeTIW85kfEtJkUGB0OPW+VsjyFUDTsMuf1gjVR0l06HVchRWw4
	 8UpaUnFhJ8cv+irSkFm5AVs4+mVfcuDVRKfW4Eu9RPUzH2WgmUqObipJEMA328/4WC4sG
	 skZjwGkCZ9C0Fm0SVWxwnAzJ7NeCvLs9CBsgrKiHJsZsIpqLWq7jEbO4oiz197LTAaaku
	 YZMvhmWzApj5i+mgMB82hgTp2TGuxSIg4l1bHUWwTvM3BK5iFVZyKkuvKRwErN6uy1De+
	 EXjbBqn0lc19mQXIlgG0G1UhdcLG21ePZBRIPmudwxj+ml/GfKeqhfa2fIvtY6cjP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW0xwH0T;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37651606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 13:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37651606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW0xwH0T
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38acbc73b74so4015142eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290028; x=1798894828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
        b=tW0xwH0T9vbAtNk55QGM3MsIaE3Huad6eB06qZrinkF+Awz/2QPE4O01DKB6NrhhIu
         z5ukqEXgbrbYP4uvfzsb05YS70AK4I/VTQG4HdSbbMt/9sfSJ7LB7sLDK1r+6tNVtMW2
         h/sF+6LtTd7YADvjDyViLSVysBeyptRxJeRTTViEV3UI0JKN1WWo4HA96NPUCFnflSTe
         kPPquvDKe3FvkLtbjUPZJ+6lNtKcenC1HvXTVo4EJncMYuA6hEPbhf1nw5h+ZXuk0laG
         0Q2G2ZvutkhSAHXsXuI0Loq39wPuhfrOgEYJBw1VHMRd4y7+gg95mwDLuyEaNCVkGxNs
         0uJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290028; x=1798894828;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
        b=KjKSZB5/qVCW+c6sJ/dY/YT3Fnw4Z8trFMmDRCHCrgMfBuqUO5GAGM3F8iOkPsBZD5
         9VwvVBsiOZDu7vw6vybMVg0lpUzP93xtRJhQBgWhaQjfCl8V0JuFmat/vcjne3wtzLCe
         d7QNzwbubl1Bf+Oq13QG61WX01HVKmceOixwmR0ySFT5dteYbT4ap8MR+6pOenmU0Rj+
         VtCC+/DhV6uReOM+WEPAb0a8XY1NaWLz3Rh4GTrpuWg1U+p1FAZPkPyv2EYrDJuKV2ow
         S+E/OlEKbr6Zzi0qvIZFwpXoCf5+urFP1zvRCDruIRDr3RtnVq7NzdqR+bZjucO9cSvK
         j/UQ==
X-Forwarded-Encrypted: i=1; AL+hErHbdOd6ukYmDz0kiZyz6xrDnNZ+VDMiRmdo3goTRmAYZKx0/2poGIxEcqJOdEr53kcbOPe7QZuhyJs6MfpxRPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAU/1XggvJOGd7P7lNYFYMnu3/T0AlUs/2fzt81cFJUA1et1+k
	EPL0wssbWYfIjv3t4SbmWne2+EMnuGD+KOiC9gCrg92WDQjaaR4z23vg2+i2xviIKT2xbQ==
X-Gm-Gg: AZFdTZd31Ok/AVlohjxUMNtaN8cu+uEdyic3Fojq0GYiUXFTkO0W8oGUnM4Xuryk04f
	mZ8kcaTcSh4eLTYHe9a6KAK/c2HlPSYWECZOManLa6vMdWG6swg5Dooomp0wuozaJRw46mSjW5n
	OhGmx4NtfF62QJzDtbLaHRuCZ/FnwJSoKXTkrMqyrQspR1pFJ6w9f5wUQXr+jz+Pcyqpbo27/IW
	pXiFuvePcUXn+VFPHrqcQ/1JVzgs+uJ9dIe+cwUsdSpPkpPq4x3ujfNZCNLr3Yu8JwO8e6MO3Tb
	csNaTVKDE0aLLpOquhS1YA3mjEjYbaH4N5WngtEriBo/5p0PU3NNdaj++EqW5RqmYiVoiBT557X
	+J9GwfAsBkRVG+mkza9J66FF2qoqYPvFXjwuGPGliaoB3DEeykyd7TW5SIMwHBc8MHQGmT0mn4b
	WE5LhZe0xUbKmovq+ylr7oRQGL432cd2JnkBFawa90g55Y7yTQ5LBPoCa43buKNBn8CDufM+sn8
	H+Xk/FxLOMxgSA+osDUk5DDIMZFgI/o3X9k7nfUPO8CcJwDarRtjd0UXRUYh+pOoaT/ZI8fJCfY
	2EonWjHnnBOkXphMl8S0+zooqinZcJLiDFvwWjaGDS7krYG5nI4omkUBUvg=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr23118985eec.1.1798290027969;
        Sat, 26 Dec 2026 05:00:27 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm30126074eec.12.2026.12.26.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:00:27 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Stefani Seibold <stefani@seibold.net>, Andrew Morton <akpm@linux-foundation.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] lib/tests: kfifo: Cover short peeks and reads of records
Date: Sat, 26 Dec 2026 21:00:05 +0800
Message-ID: <179829000591.35100.11475160912494031184@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing peek test uses an element FIFO. A record FIFO also has to
skip the record header and decide how much to consume when the output
buffer is smaller than the record.

Queue two records of different lengths. Check that a short peek leaves
the first record intact and that a short read drops its uncopied suffix.
Read back the second record to check both its length and its payload.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex helped draft the test and run validation.

 lib/tests/kfifo_kunit.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
index a85eedc31..1e866f968 100644
--- a/lib/tests/kfifo_kunit.c
+++ b/lib/tests/kfifo_kunit.c
@@ -7,6 +7,7 @@
 #include <kunit/test.h>
 
 #include <linux/kfifo.h>
+#include <linux/string.h>
 
 #define KFIFO_SIZE 32
 #define N_ELEMENTS 5
@@ -198,6 +199,32 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 3);
 }
 
+static void kfifo_test_short_record_read(struct kunit *test)
+{
+	STRUCT_KFIFO_REC_1(KFIFO_SIZE) fifo;
+	const u8 first[] = { 11, 22, 33, 44 };
+	const u8 next[] = { 55, 66 };
+	u8 buf[sizeof(first)] = {};
+
+	INIT_KFIFO(fifo);
+	KUNIT_ASSERT_EQ(test, kfifo_in(&fifo, first, sizeof(first)), sizeof(first));
+	KUNIT_ASSERT_EQ(test, kfifo_in(&fifo, next, sizeof(next)), sizeof(next));
+
+	/* A short peek leaves the entire first record available. */
+	KUNIT_ASSERT_EQ(test, kfifo_out_peek(&fifo, buf, 2), 2);
+	KUNIT_EXPECT_MEMEQ(test, buf, first, 2);
+	KUNIT_ASSERT_EQ(test, kfifo_peek_len(&fifo), sizeof(first));
+
+	/* A short read consumes the record, including the uncopied suffix. */
+	memset(buf, 0, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, kfifo_out(&fifo, buf, 2), 2);
+	KUNIT_EXPECT_MEMEQ(test, buf, first, 2);
+	KUNIT_ASSERT_EQ(test, kfifo_peek_len(&fifo), sizeof(next));
+	KUNIT_ASSERT_EQ(test, kfifo_out(&fifo, buf, sizeof(buf)), sizeof(next));
+	KUNIT_EXPECT_MEMEQ(test, buf, next, sizeof(next));
+	KUNIT_EXPECT_TRUE(test, kfifo_is_empty(&fifo));
+}
+
 static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_reset_should_clear_the_fifo),
 	KUNIT_CASE(kfifo_test_define_should_define_an_empty_fifo),
@@ -209,6 +236,7 @@ static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
 	KUNIT_CASE(kfifo_test_alloc_should_initiliaze_a_ptr_fifo),
 	KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
+	KUNIT_CASE(kfifo_test_short_record_read),
 	{},
 };
 
