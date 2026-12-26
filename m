Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262664;
	b=5F8MtxxempseB2CsOG1vjGnSLuaUjrEnvURIols5Egi7NeXqML/9bNslW/Xd+I0qb1ck
	 x0+LER4bNWybqKJ2osWb+QczvyJCrtDwAdfFA87EJuFd5GnPaQcPdYyJarQ2hBeYgKcf3
	 +A5UbYFgI8Z8j90NhM1Vn0x3tyIGbEkFHUffHZwALIz+kQJPewZPFxhHvrLNWZ+FdofqW
	 dXnDs6ZGKtX42ZqZKRLOQppgrJ9P/jtquqDixazK0K0r4/pV3pcr3/7+mTtMX1nY49nLJ
	 9VAa+4eSgZMgA0nRr6EdhkplAVFXXKL1ectxFwuqHh8KWEGpAkkYN2W59vM8+h0ejqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
	b=UO19OntwL6wkpAybn3wM4spBcCKhj3AuQTa95t3Hj0czpY/rNGPh140O1OmRASAI/mrt
	 +hdxmxfFN+g5OWb4ZgJb+/jXkEGg+b4fwhgfKzkeahm9P8vTz1Lh1YN389xQm9XxFFT4S
	 tL0FrBJDyQ6OynEGfpyxAwPhGEWQqLInMc8oR3kr3nAkvMiEQCYwKDG+/Lvlevy72K3Tk
	 OWJbcVJW8ZpWIlibfIUEeJispjXo89HPJFW78+v0ybU61CulhqEKfsTojszvkTnPdS4o9
	 mx7HIk6KUrUmop4U4cDGvw1RUpycuVb7L+N1lrcPom/pEEmTTtMLH4R2ObNbulAy4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70249606A680
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70249606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1749818a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 21:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262664; x=1798867464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=J4+6actQOir27dQxJfIsTJsaECaAzGSUAQXC//5GbZWk2ccFdXi9QlIP0HAI99ihn6
         r1nhV3jHSwNVvvWjD4AdUbAN5a5ZEiR0pkZWGB81CWj/yuFB94vnxRoQkcVzMkC2j7RA
         rQyuY/l9ZKd80GLOfzyzYAfBK2buj5CvSod/3Tz4sLVOt9qy4aWsR+c95OghGva2gh5+
         HupDNZx924vEmrAoGZKVyxn7+nTWMEbBAweAajJYOekhwqZqe0lwkM0VaXYleUBXJqao
         U88xWymGXPziYxqwVzMXxJ4/RQaWUmNFyEVDVVyQyy9FpSEFfCSaqHzC5lwqAgedFqru
         pPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262664; x=1798867464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=ThrExwbnlxp+VEUij9mT2+eD5ki039IBDWiZNq2/6oZYTf/Y7LTN2WiquF1W2CO1Nx
         1lzYYkuwTgpnBXqcSz43kT8jLrLehfG1LRQRJ1TfRTduh/O3M+egnz4am7qXmNcgcpN3
         fxRURY1yHRplEdOYK3xgeHPgAAcKQIYpa1Uewek5MRxzAqOpbM3zRZLAqd1yvPO+RAtA
         NeOE0eDHbucSDRPa81JJrmhKudOcxbBxJulFJmAfO53A1YyFvqkIeS1FmyyJ+tiY4oZ0
         yzHHkXq4obug9a1kkFnsNi3Nv9hZ0cj4Emmzta4gFlhqFQXPMy5TUuw4wSMJCtDGfBY1
         NoiA==
X-Forwarded-Encrypted: i=1; AL+hErHE/YdIi26wbUFWv4rhRK8a0M7z80hYKjEmfCN4p6ir+4KrLrEukkkIn/IRZMNx+ORdo787HQABTGAzSzz6Nqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtsghwiHvxQGAHAczsGDE6N3BDr5xMbfrtnZElzQnaTo0xdkip
	h66FkaLBzotzvDJCUE0aEKn6lNRPy33RJEbE0igxEsqoenvDVuURsVdu
X-Gm-Gg: AZFdTZciBg95oK4MFXGec6cGbqijD6P+TXnCxeXYP3OCdeyiZLSPwlalzWvBynf9VdB
	rb2p+Wdzzi6nV+T1rXERqKZce/htOiNmXJW6gkZximDFn3KlOG6U/pI4FnGVlHOXxv+N0BVlvJW
	+eExE4PUlj2QEGeGX11hpn7+msHDstJEdlBnL0imCUuN0mNLklKqaTc/nwHU4n6Z9+S7xjftZ5R
	oMYUf8mKisM7DcgR4XCNMasgKXmCACraRkDvUxudZho2jF/VXCFBYmyZtcP5w6pPQqaz7tKZXQ5
	zQc4GcAf60MrrHm5wvR0hUHupV6PaJuWRbsRYtillzrHciLkiGgrgSVwZ1yeK04MVh++oZNUALb
	94drYKw6hhU9sj8kHBuVXb6NQC63PgDxjT4CmhYRrdkpg3saxwQKVL0Yn5QC2dikjT1+jeJTF7y
	w7Ydv63ZJXMwvIENCECdhjca+wbQJL80+7ulDE8l0uTQWMAdu3eZnAGDZWjoWsXTC94x+cWD6bM
	vtinzy4q+o+wq1n+yEMorMNW/efSO8gi1NB6yZGu7aJB/8STzKFZELzsOs2EnDn+e3TUGLw0IzP
	38oRx4IiE7ZLFSGlF78HkYFk/3f2VpUpLYJ3j/WFcG6Bc46lJ/6yFyMTN+a+MZhnccviUeHNYyl
	11+Yrw7VbuM409J2I0C4CYJ7W4Kq1VwVj0w==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr9287091a91.2.1798262663707;
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm36519064a91.4.2026.12.25.21.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 1/6] list: Add list_entry_safe()
Date: Sat, 26 Dec 2026 13:24:11 +0800
Message-Id: <20261226052416.87131-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

list_entry() expects a pointer to an embedded list_head. Passing NULL
to it does not in general yield NULL, since container_of() subtracts
the offset of the member.

The compact list helpers in the next patch use NULL to indicate an
empty list or the end of a walk. Add list_entry_safe() to handle a
possibly NULL node pointer, following the convention of
hlist_entry_safe() and rb_entry_safe().

Test both cases with a list_head at a nonzero offset and check that
the pointer expression is evaluated only once.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/list.h  | 13 +++++++++++++
 lib/tests/list-test.c | 16 ++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 90954c94f18ed..965d7979521ab 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -652,6 +652,19 @@ static inline void list_splice_tail_init(struct list_head *list,
 #define list_entry(ptr, type, member) \
 	container_of(ptr, type, member)
 
+/**
+ * list_entry_safe - get the struct for a possibly NULL entry
+ * @ptr:	the &struct list_head pointer or NULL.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: NULL if @ptr is NULL, otherwise the result of list_entry().
+ */
+#define list_entry_safe(ptr, type, member) ({ \
+	auto __list_ptr = (ptr); \
+	__list_ptr ? list_entry(__list_ptr, type, member) : NULL; \
+})
+
 /**
  * list_first_entry - get the first element from a list
  * @ptr:	the list head to take the element from.
diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index f54facdb77ce7..fa70341aaaaef 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -575,6 +575,21 @@ static void list_test_list_entry(struct kunit *test)
 				struct list_test_struct, list));
 }
 
+static void list_test_list_entry_safe(struct kunit *test)
+{
+	struct list_test_struct item, *entry;
+	struct list_head *nodes[] = { &item.list, NULL };
+	int i = 0;
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_PTR_EQ(test, entry, &item);
+	KUNIT_ASSERT_EQ(test, i, 1);
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, entry);
+	KUNIT_EXPECT_EQ(test, i, 2);
+}
+
 static void list_test_list_entry_is_head(struct kunit *test)
 {
 	struct list_test_struct test_struct1, test_struct2, test_struct3;
@@ -811,6 +826,7 @@ static struct kunit_case list_test_cases[] = {
 	KUNIT_CASE(list_test_list_splice_init),
 	KUNIT_CASE(list_test_list_splice_tail_init),
 	KUNIT_CASE(list_test_list_entry),
+	KUNIT_CASE(list_test_list_entry_safe),
 	KUNIT_CASE(list_test_list_entry_is_head),
 	KUNIT_CASE(list_test_list_first_entry),
 	KUNIT_CASE(list_test_list_last_entry),
-- 
2.39.5 (Apple Git-154)

