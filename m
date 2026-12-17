Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=mdCNJbGqLYyGJvpB2KJVrncTKCAFmMtaMW2f5CeBvmSPEU+1pPsRF4kd3Iy+1qFYvcKi
	 usoCdYoZzFp44Fd3YMQszDm6XHWqVySgVyr9ltM2FoZ33PfRGbGvERF+OwpWXepE2IeUv
	 mj7NDA8digqz49jckbRz2FXP6DYPR+XhCNgWJe1UhNDDlzHpVGdyOfHsPXb7CFbaLS1nQ
	 GTYslcO3gLd22cipZOjaWzeGJT1T742Fi1orz5dbkecwZZjT7gYRTvZ/ObQ0+0hriXlfh
	 dA/X9aU8mCPRjl+klXKiIzJ76iUVBN/c45j0A7bLmFYB5GpcJ2gtidXMc3EamaAUBjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
	b=eLUAHNttYw23CkVC2wiSkeQSGwVZiom2OjqJ0C3m39CYVB25heOxOh5l6rPjhpTSbLNy
	 3avtwtoyqMrRWAMlqnOutEgP60PWWrEJtQXIAss90pAALJLB9SFQBnCllVf9oA0k2sOmw
	 BreoF8tkh72apJAiKKq3vXSL0A0WJwF2a9RWDrq7oQZ5jadc2ie563Eigpe8lwS5542EX
	 dx53ggVbm7cXJZ841Akhe7vnLUZiwyVG+wj7JtyNKMmhdajgtpK4wbmFgqY8x1AwJC81p
	 vBWLWUxWkAFb1At1cYaURHjtC2S3mF78Aia0p4k9yDhPWkoQhC9GNOholBoQeXv5xhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA9160A2614
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA9160A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso335582f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527499; x=1798132299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=0gJU1IAE2SK7e00c8fZiZT6fnFPEcZCPN9wQjFWLGHnC2NJ7oJtCa4IDXZo7l/XXO7
         NeSpjYROk4B49fZx8Ga/BNwX/sbSfTWa5fmnp8rvpqE7ImP/L8pir+La58GXDkCOYwx4
         JzVZT0IwOD2PY29BAOoCfy2e0O0/bJqF6etLMEBoLsBPs/8VO2BUtJWlaDUiKdnAYooC
         SikmPK+URRGd8HQY1rM9l7DiLaVg34I0Ksoc1Sr5eNULZ/KSuCbLguTSNTDSJDmhXbej
         TNPyuu/LOVCf08XIKNWMQtzW+WN2G7rsZN+QQV+P6JcTUBmvQ9AI+2oIf1IfbV5IRK77
         0QUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527499; x=1798132299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=MQnMUAzziSqAKEoktTot6E4ATbg4AIl1h2wOzZ/Ukd8a7/1fMfJzDNldIjt+qhXHwx
         myjc95X8HVtMSIataIvH/xeD6NC7wntf/VHi0UBqYW/DsTuAZZpT0vfYiGuHXK+odI8c
         hLwn8UfcBX96c/8vlt+80U2AYeyxk7vvjUWRYcaxZXMouEADovrS2gqPhBmyDZOEPqsa
         ECcdUgGJHvJID939kCirYvJpmmgfIKo2XCOn7Z/NRJK+zBrX60fJQRaPOHhl8rxXeASP
         4eZLbsqyjl/DN3x6On0OvCo1FhtQg2Li6e8CfRSLqPpOsp9IlhPQ+/8D602JRHRefOGw
         Q39w==
X-Forwarded-Encrypted: i=1; AL+hErE7V54tVKP+m6KNMs5FB0oq5XFko9GF7VjLLH0QubOvxpH+Ht2Q/aW1wZK0cVLoLxc6pmXMhlOw39DJicdCgc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv39UUnxwMxT4bRfhymyUDEuA1cIjWoFxdy9ytsxg0qiYiNr6I
	a8gapnEqIR/rclTT4oNMMncivjOMHmkXXfMk5wjONb9B0UkD5adFbDtb
X-Gm-Gg: AZFdTZcHgVRksi122Ft5jm9WY3FzX39vAd2ivG6TchsfQ1axi7WsrLgZ/Yw4ht+zIDI
	ixWHGqlIZfeZzKJGKPlm4bZbkP5Euj3DJzparx29YOT+cpA4NoDxZbvbUq7dLP2skUiXDJnNQZG
	DPB7dvL6KIPz1NhG2/AVHkjzD1A6vEzOCuvb7TYtei2yMZxme+pBM0HuXYXrACKMDsYvJu5Xuto
	jzzbmg/W7cmViAZunZWFfQsGmkaVZy3yFGOf5RTRDRmzmiTLi5GzbGo5TDG0w52C+jbZlKdNZYd
	ED38v36yaZL7/YI8VHuqYo3RPvSPV4L2zGIP/OQ2K4cvgZFE7l7dwrxS0aTwRqlPzbGgNhyiOSv
	THpqye0IWzR8wHrUDiKC2u8/4ITkK2/JjPUuO8n8m2VhwrEp1YLKe4G+hhD9g4YjlfBc2wMieL2
	0ZXRz8YHi0oNLStZAka+kDJz4YYFmWRi/HC7A+5kJEEwKXjOitEp5qWxPo1CXN/tHTG/SZrDg0A
	IIENh6EOidqJEgJOUz19uXFJNU/1v3jJAZC7gxxwRzFOdRXchQFyngXsRiuhnSNGHCILvMaW0GM
	oBhWeDi8Bj7mMuKtUge4EZGkVs/KfUEaJOXOgo7e9bwwFNyl9XKvkfkq3VofjY1mjO+qfibMdt4
	=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2020 with SMTP id ffacd0b85a97d-4ec55622213mr3512324f8f.55.1797527498875;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8540327f8f.34.2026.12.17.09.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:59 +0100
Subject: [PATCH v3 09/27] selftests/landlock: Assert
 tracefs_extract_field() results that are used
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-9-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Several trace tests check tracefs_extract_field() with EXPECT_EQ() and
then compare the extracted field.  If the extraction fails, the field
buffer is left uninitialized and the following comparison reads it.

Use ASSERT_EQ() for these calls, as the other trace tests already do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/trace_test.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/landlock/trace_test.c b/tools/testing/selftests/landlock/trace_test.c
index cb49ce8dbeda..1795d41b779f 100644
--- a/tools/testing/selftests/landlock/trace_test.c
+++ b/tools/testing/selftests/landlock/trace_test.c
@@ -175,25 +175,25 @@ TEST_F(trace, create_ruleset)
 	}
 
 	/* Verify handled_fs matches what we requested. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_fs", field, sizeof(field)));
 	EXPECT_STREQ("read_file", field);
 
 	/* Verify handled_net matches. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_net", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp", field);
 
 	/* Verify that no permission is handled. */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_CREATE_RULESET(TRACE_TASK),
 			     "handled_permissions", field, sizeof(field)));
 	EXPECT_STREQ("", field);
 
 	/* Verify version is 0 at creation (no rules added yet). */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"ruleset", field, sizeof(field)));
 	/* Format is <hex>.<dec>; version is after the dot. */
@@ -363,7 +363,7 @@ TEST_F(trace, create_domain)
 	}
 
 	/* Extract the domain ID from create_domain. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "domain", domain_id,
 					   sizeof(domain_id)));
 
@@ -371,7 +371,7 @@ TEST_F(trace, create_domain)
 	EXPECT_NE(0, strcmp(domain_id, "0"));
 
 	/* Verify parent=0 (first restriction, no prior domain). */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "parent", parent_id,
 					   sizeof(parent_id)));
 	EXPECT_STREQ("0", parent_id);
@@ -387,7 +387,7 @@ TEST_F(trace, create_domain)
 		TH_LOG("Expected check_rule_inode events\n%s", buf);
 	}
 
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
 					   "domain", check_domain,
 					   sizeof(check_domain)));
 	EXPECT_STREQ(domain_id, check_domain);
@@ -621,7 +621,7 @@ TEST_F(trace, free_domain)
 	}
 
 	/* Verify denials count matches the single denial we triggered. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -906,7 +906,7 @@ TEST_F(trace, non_audit_visible_denial_counting)
 	{
 		TH_LOG("free_domain event not found after 10 retries");
 	}
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -955,7 +955,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * (landlock_net_port_attr.port).  On little-endian, htons(8080) is
 	 * 36895, so this comparison catches byte-order bugs.
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(buf,
+	ASSERT_EQ(0, tracefs_extract_field(buf,
 					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 					   "port", field, sizeof(field)));
 	EXPECT_STREQ("8080", field);
@@ -965,7 +965,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * net access bits are unhandled because the ruleset only handles
 	 * BIND_TCP).
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 			     "access_rights", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);

-- 
2.56.1

