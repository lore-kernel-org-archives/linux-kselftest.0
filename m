Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821934;
	b=fhRSDXFqQf+exJ+ijOF/LMxc6Jc2FfvRTOzkBMnxJoMNupV0Fl6RQlNEemU0uhoseO0T
	 dD6e1gQM5jRKcFexLig0+nnr7hePkKuPcDgCkl9X2vqbYYBOmm/+Cuo6LOHUo+xLWfyQs
	 urjhBZzRUNlTFwPa6zGWjF55bWc4aTwng9SihONtmFYZs/Z/fuuAXqQ/lGFon1UyN8zKi
	 jlveW4Eh661L+/mVzNKorh+H8Mxs/lk6xrIvRNbVJ4U1UqEbFUgsNBC6OoW2ZFzpGlGCR
	 Ov48mmrCoqBpM2EWIbwZQMO6LpaB1kCsf96zPOzD+t2Tm3KfgXl5yRlFX4JLUp28Hvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
	b=3l/ooCfFsrDDv+Rogkhfg/Bilrk/8GbjK4FpaX/N9EFdrf75lgV3oJ2zPziC9/r3LY77
	 hhsCMNtGERmq+FmXO+hPSZp8dBGeTV+H7/hINw8CQy7i7x4m4Pz5ZdYelXP7gqUd7YyTC
	 T4QpZvBydrvri7w5k/XibWwkOyr+OUjcTVxlim1u+69iIK6LaFc936FBT7NLsBlyu5Hwm
	 cMy/PlTiAkI29QMZAzxR8gIVtXj0cvAoKQPxzaUC53atFEa5xlKe3aUmx4ofTKdMYb59V
	 6H5/XYBhDBAoygywhaZsGi7N/PNuAh19Vx3wkT+vZsMjuxpCBViZYXea38qF63PHNhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eceE3d5T;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A936606A332
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 02:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A936606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eceE3d5T
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso2980126eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 18:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821933; x=1798426733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
        b=eceE3d5TcdDaTUZydYQTszWv91t8JbvwiybfBl8qBhrogmeOjTyWLHFR2NdN9QY3Lk
         gOhFtW+qjUhe8jmvcTUqgIMrR3pvoLgbgAQGpGLK+aWXFoU/6U3rRdj81zEjqNmiOEfe
         WixhEMpYgZDnEu5OZGH6NJ2/emAcj0xkTuFj/zNVE3RFFZeJeghGnsiI2JlFUqXaTIsA
         gkq7g1JFa7pPR9CaQ2WOI+vi26v4V5ppj60kJEI/vLKtVhZYYNSoO/O5frH0dM+ruZB2
         kPu9jv+ycpC9/3C1dCf1By8nlFb37Ofm1qSN0SUWEeAa+obOhmOpzs9TYVBKYd3sU3pK
         4GvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821933; x=1798426733;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
        b=DN3EBtBBmB4reQvAgbCuuBa7k+90HJLaeDtixaWVUi/ZQerngdNbGbDLFS7z/ruTXu
         ZT1z9AHLTXJ6IyUHYmWRdfbVd8mExDNczkbzSzIcdn/tNSaFKBUTte8T6fMfFh0nBFL/
         D2sDwR0tqTEoXaJddk4U0at1B2KmOgKi8BoJch3zGZ3zwqhT7weX+gwjMjqz5Ww+hF4a
         QgS7w0400mXSbETKSXBciN6DRiUr6qrfLF4DWBXF3tSgVPqmRQz/ZyDwee6hyUmdpc+c
         1ymqS4pAuCt53tWzBE5qyyLXfMrjR3T35NE658xmrvfpy10LxdUdsnz7AajV2WY5Sny5
         oq5w==
X-Gm-Message-State: AB4q+uE8/vP3a7TxqqwQ5HQq07EsXcdaAWeryGnjaiQPPgmCUl8iP3Gf
	jLuRo9emXHBjWHvwfuhKiXu/MhRSKgUoPcSSBxL+M6LtyB4wZgQYM1ovJBHgfgYhJhwReSNN
X-Gm-Gg: AZFdTZdLIcXsiLtTz/rFq23/Xo5E6Ug0dmfRb4hAAgAHeYaCUh8y+MSRC1hum9r3mrQ
	zgCbgSKksMU/432jXR6nAVzOtpj/PCtE1SKEyxI/8127tSKSnKjUap7EC9byuqKHIV1dt92oG7w
	0+w4xB6TiKpoUFqXjwokNe/QO3iRNuPzggxFRJT6NzflGvn4l0BueNKlKUUS12mPvfJd5AnslE8
	4A3KuO11iRTKhBE43a/3jy5/csVp3vxS5Ed95426zhMlEMorlh0oV4xpyBKxbqN9gaiPevqr9df
	OlRZV7FklGXuY+4V0HfAkTyW7mqOZyb4mee1rA8uTaS4jD3PnttOg0dhTlCckF+DFeCC1mddPj8
	B+pmFx3qaOb23euOrL0DQMao01J1/1rDGyZ2ZWcPFbuEG2RYtYyU5ccO4Qau0OPLx05DH3xw9JF
	UJVAHGQ6nER0XcCRI7VmLo3s0jhW0WNU79F5X7coDe8LCdtYmjmNql3BzZqyWGE6aR72NMEv3li
	2MLeDgH8giRJ9EoAe8d7yXcP4zVvwrtP8htNu27aX7rNHq9SlCwEhUo53hwuGwO7MXBWJ8jn0t8
	BgQ2GNFoRdeBo8GkHVsRvIAJv6aW9E5ZQHbZTPdB6xHFO5hCwN2Cyutq
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr10052702eec.4.1797821933282;
        Sun, 20 Dec 2026 18:58:53 -0800 (PST)
Received: from [192.168.1.6] ([108.210.242.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm19470277eec.22.2026.12.20.18.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:58:52 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: David Gow <david@davidgow.net>
Cc: linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] list: test: cover hlist_splice_init() with empty and
 non-empty targets
Date: Mon, 21 Dec 2026 10:58:34 +0800
Message-ID: <179782191481.31936.14619234361399565526@gmail.com>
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

A forward walk after hlist_splice_init() can show the right order even
if the old first node of the destination still points back to the list
head. Deleting that node would then unlink the newly spliced entries.

Splice two nodes onto a non-empty list and check that the old first
node's pprev points to the last spliced node's next field. Also cover
a single node spliced into an empty list. Check that both operations
leave the source empty and the new first node linked to its new head.

Omitting the update of the old first node's pprev in a test build
left all 18 existing hlist cases passing. The new non-empty case
caught the stale link. All 20 cases pass on UML and x86_64 QEMU with
the original implementation.

Codex assisted with identifying the coverage gap, writing the tests
and commit message, and running the checks.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
 lib/tests/list-test.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index 6d9227a2b..c8ff9aaf4 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -1011,6 +1011,44 @@ static void hlist_test_move_list(struct kunit *test)
 
 }
 
+static void hlist_test_splice_init(struct kunit *test)
+{
+	struct hlist_node a, b, c;
+	HLIST_HEAD(from);
+	HLIST_HEAD(to);
+
+	hlist_add_head(&a, &from);
+	hlist_add_behind(&b, &a);
+	hlist_add_head(&c, &to);
+
+	hlist_splice_init(&from, &b, &to);
+
+	/* [to] -> a -> b -> c */
+	KUNIT_EXPECT_TRUE(test, hlist_empty(&from));
+	KUNIT_EXPECT_PTR_EQ(test, to.first, &a);
+	KUNIT_EXPECT_PTR_EQ(test, a.pprev, &to.first);
+	KUNIT_EXPECT_PTR_EQ(test, a.next, &b);
+	KUNIT_EXPECT_PTR_EQ(test, b.pprev, &a.next);
+	KUNIT_EXPECT_PTR_EQ(test, b.next, &c);
+	KUNIT_EXPECT_PTR_EQ(test, c.pprev, &b.next);
+	KUNIT_EXPECT_PTR_EQ(test, c.next, NULL);
+}
+
+static void hlist_test_splice_init_empty_target(struct kunit *test)
+{
+	struct hlist_node a;
+	HLIST_HEAD(from);
+	HLIST_HEAD(to);
+
+	hlist_add_head(&a, &from);
+	hlist_splice_init(&from, &a, &to);
+
+	KUNIT_EXPECT_TRUE(test, hlist_empty(&from));
+	KUNIT_EXPECT_PTR_EQ(test, to.first, &a);
+	KUNIT_EXPECT_PTR_EQ(test, a.pprev, &to.first);
+	KUNIT_EXPECT_PTR_EQ(test, a.next, NULL);
+}
+
 static void hlist_test_entry(struct kunit *test)
 {
 	struct hlist_test_struct test_struct;
@@ -1192,6 +1230,8 @@ static struct kunit_case hlist_test_cases[] = {
 	KUNIT_CASE(hlist_test_is_singular_node),
 	KUNIT_CASE(hlist_test_empty),
 	KUNIT_CASE(hlist_test_move_list),
+	KUNIT_CASE(hlist_test_splice_init),
+	KUNIT_CASE(hlist_test_splice_init_empty_target),
 	KUNIT_CASE(hlist_test_entry),
 	KUNIT_CASE(hlist_test_entry_safe),
 	KUNIT_CASE(hlist_test_for_each),
