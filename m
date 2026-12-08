Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720718;
	b=BCfemfWV9R7Chb/XUGN6dktNFFmItG5aX65m9ckg8I3bk9sslY09N/wpA9URttgMaWv/
	 fMgXbLCSGdgj0jy7VuO4NpQkkf4i02aFNOml7axy0+r4nWZFxb4pAxN09MEj8Jvda1L2E
	 7GzM9pkXjiR1vLnhJLhRvVRBvBRW6mZsynyvE+ygCmQWVCguZ7zmAfZ8UTS7IHtME780a
	 znH6R9eG6r5za3HrOHq/Zyik5nx9m1C9HUWt9BJigQbhZ7zzt2h8RcFFzgzVeDlJfhCbm
	 GhnQMvs3T0YDpdSdWbEnNAN+G5bVP2JshAjN2g93NdtCM88NusdBUDncGrHcLPPOpzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720718;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hes2BgXYzcTcrsVEySHhlfBIXaoj2HVmoDffQ7YJQs0=;
	b=yb9O0FmtiJqFS0kqg3kiYG5DNEU3BpLPuypEbzMuQfuSk+lTtWbIQDFWVNQPI9zOipb7
	 XXSiJA8+4jdJPPzBOdtGos65pJrnG3uuEMQEe9jae9wpMugcqFLuzpEnmYBodU5neKqgu
	 EXTSBs45MZ+SiE/n4E8eaXPFJ06E4fm3jOscXYzwBcK75UKCnngkcsopiFUCjY3BU0HLg
	 OmC0rc+IXcJ9O9TOmyy9WYIoeJbFpaQJwUqZ8h5O1BRykWID34mLmAu4/htExzQtl42ni
	 9SxVcPZAd0Kh17FJEFxsaB7A/s37RY0Oa6adZAqQtTQ8cGNhNMm3xcj4D7yThZwWmMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TefUTVwR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28BB606A333;
	Tue,  8 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TefUTVwR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796720718;
	b=E8XY19Ig3DYz7Z1IkkYWYvUNPZn7vheFRV0feYqmArP3rscmRDYr71oE+12ZEKOwPeDM
	 k1IxxTTUz15Aohz0j3s8J7AiQ9fDGrB2iYQ6zdV3NOGVD6kZ4aUZ6UoS8vr59Kb7IdiUe
	 RbA9pwI/Q+xoODFdW83GwyNyhDxPCZYbQ9sNs1Ko9eKja6VoJqR8RXhIlSIU1/G7XrWRD
	 hhOMgCooaTDvDLClaZr5wwFfuQNPSCzaQCNEdhhb6/0vcB+hgOeNea2w+3LC8CfnvYtzs
	 BqpLq0rJXeQsUF24T3lCbwc+2GiGi0MJiu/dB0K6VUpFbnTqgQ21BJwz48Y/ao8UaHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720718;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hes2BgXYzcTcrsVEySHhlfBIXaoj2HVmoDffQ7YJQs0=;
	b=bc06T1P+u96n+ZDJ3yeHClV7pew/dbaGkyKGrcv9sFtGzC+O5wt6/mull0C/qD/eYGwv
	 4XA1FKAYejlBiybyYu9eMU05KFgCo0i3XJCBFS+Pgc7DWWejB3E2P0A+NIQfaVmeLjGdV
	 LLqKDMNr9M8vPHDAPZc+j5zmxlgYC2lJFNxWuF+jA6yJwXNomX7BEERLT51wP5aCpbJ6C
	 wOFA/AXvAUazXoMVRasdIZIG4pszeLUwBKIOWFwPlok/H2HQwd3Yv8EcyDyx1QEkSi4M3
	 +EM2tmFh1U6Jo1sEeJ8ItzZBNd3AsSwNAK/FO/1jFjGT8e8xvYdwdEwqYRuwK2ezm7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E598C1F00936;
	Tue,  8 Dec 2026 09:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720718;
	bh=Hes2BgXYzcTcrsVEySHhlfBIXaoj2HVmoDffQ7YJQs0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TefUTVwR1pHoHXdOPhKQw87eSTgKhYJPf2meaXUCf2w8dLHJdIaxXTwbp7/2yXsfZ
	 jJrVaxzj9yeI7vCVe0+LXpxxoUXUWr1YEXcapZhoTlscCGAwDJfnBu9FBpXCM1Yp/C
	 bV8VvYXXxxCOWkYGYa7szZzfAuYcccftSKy+nzLAAAs+T4ZXSgYQFPcpXmwNdoCHXg
	 3aX6CHGeFOKK5KTKCSQBn2YgbRcuhoARKyagU8WCj2VqAFu2htNjdISNx7t3KHIh/D
	 CB0Xdn7pd7bjnu0F2gPnlpV+YLgM3bgxC0oOSh/mB1Guq3Rl7fKHWtHHqevq2IOVca
	 W2nLRoReacjoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E2855121F;
	Tue,  8 Dec 2026 09:05:17 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 17:06:01 +0800
Subject: [PATCH v2 1/3] kunit: fix filter list parsing with a trailing
 comma
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-kunit-attr-v2-v2-1-f40884465e4c@qq.com>
References: <20261208-kunit-attr-v2-v2-0-f40884465e4c@qq.com>
In-Reply-To: <20261208-kunit-attr-v2-v2-0-f40884465e4c@qq.com>
To: David Gow <david@davidgow.net>, 
 Brendan Higgins <brendan.higgins@linux.dev>
Cc: linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
 kunit-dev@googlegroups.com, Aveline Noir <jm5905938@gmail.com>, 
 Rae Moar <raemoar63@gmail.com>, linux-kernel@vger.kernel.org, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720760; l=3974;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=Y+2iAf7SuIti8toXxr4fWt01oQJaFFmTUxnoftTMT3s=;
 b=FigarAYjs3b1iNIhzH87EjZ1UV+Af7KQsRXwCh5DVj+EBv5ye096WCh8aWCO38fTF55kG9gvl
 ILEw4Kg7aMcA5OAvZ8+czOwsUyqZ91cemUJgusy67P8ygIlL0l9FYRP
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

kunit.filter= takes a comma separated list of attribute filters.  If the
list ends with a comma, e.g. "kunit.filter=speed=slow,", the empty last
segment was counted as an extra filter.  kunit_next_attr_filter() then
left the cursor at the start of the string instead of ending the list, so
the same filter got parsed and applied twice.

Only count segments that contain a filter, and end the list in
kunit_next_attr_filter() when only whitespace follows the last comma.
Also stop parsing on the first error since the cursor can now be NULL,
reject a non-empty list that has no filter in it, and reject a list that
was not fully consumed, e.g. "kunit.filter=speed=slow,,".

Fixes: 529534e8cba3 ("kunit: Add ability to filter attributes")
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 lib/kunit/attributes.c | 24 ++++++++++++++++++------
 lib/kunit/executor.c   | 20 ++++++++++++++++++--
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/lib/kunit/attributes.c b/lib/kunit/attributes.c
index 6d7a53af94a9..d430fa198bb0 100644
--- a/lib/kunit/attributes.c
+++ b/lib/kunit/attributes.c
@@ -8,6 +8,7 @@
 
 #include <kunit/test.h>
 #include <kunit/attributes.h>
+#include <linux/ctype.h>
 
 /* Options for printing attributes:
  * PRINT_ALWAYS - attribute is printed for every test case and suite if set
@@ -319,17 +320,21 @@ void kunit_print_attr(void *test_or_suite, bool is_test, unsigned int test_level
 
 int kunit_get_filter_count(char *input)
 {
-	int i, comma_index = 0, count = 0;
+	int i, count = 0;
+	bool has_content = false;
 
 	for (i = 0; input[i]; i++) {
 		if (input[i] == ',') {
-			if ((i - comma_index) > 1)
+			if (has_content)
 				count++;
-			comma_index = i;
+			has_content = false;
+		} else if (!isspace(input[i])) {
+			has_content = true;
 		}
 	}
-	if ((i - comma_index) > 0)
+	if (has_content)
 		count++;
+
 	return count;
 }
 
@@ -347,7 +352,7 @@ struct kunit_attr_filter kunit_next_attr_filter(char **filters, int *err)
 			op_index = i;
 		} else if (!comma_index && input[i] == ',') {
 			comma_index = i;
-		} else if (comma_index && input[i] != ' ') {
+		} else if (comma_index && !isspace(input[i])) {
 			new_start_index = i;
 			break;
 		}
@@ -383,7 +388,14 @@ struct kunit_attr_filter kunit_next_attr_filter(char **filters, int *err)
 	if (comma_index > 0) {
 		input[comma_index] = '\0';
 		filter.input = input + op_index;
-		input = input + new_start_index;
+		/*
+		 * Nothing but whitespace after the last comma: the filter
+		 * list ends here.
+		 */
+		if (new_start_index > comma_index)
+			input = input + new_start_index;
+		else
+			input = NULL;
 	} else {
 		filter.input = input + op_index;
 		input = NULL;
diff --git a/lib/kunit/executor.c b/lib/kunit/executor.c
index c798a02470d8..d52765978119 100644
--- a/lib/kunit/executor.c
+++ b/lib/kunit/executor.c
@@ -204,15 +204,31 @@ kunit_filter_suites(const struct kunit_suite_set *suite_set,
 	/* Parse attribute filters */
 	if (filters) {
 		filter_count = kunit_get_filter_count(filters);
+		if (!filter_count && *filters) {
+			*err = -EINVAL;
+			pr_err("kunit executor: invalid filter: %s\n", filters);
+			goto free_parsed_glob;
+		}
 		parsed_filters = kzalloc_objs(*parsed_filters, filter_count);
 		if (!parsed_filters) {
 			*err = -ENOMEM;
 			goto free_parsed_glob;
 		}
-		for (j = 0; j < filter_count; j++)
+		for (j = 0; j < filter_count; j++) {
 			parsed_filters[j] = kunit_next_attr_filter(&filters, err);
-		if (*err)
+			if (*err)
+				goto free_parsed_filters;
+		}
+
+		/*
+		 * kunit_get_filter_count() skips empty segments, so make sure
+		 * the parser consumed the whole list.
+		 */
+		if (filters) {
+			*err = -EINVAL;
+			pr_err("kunit executor: invalid filter: %s\n", filters);
 			goto free_parsed_filters;
+		}
 	}
 
 	for (i = 0; &suite_set->start[i] != suite_set->end; i++) {

-- 
2.56.1


