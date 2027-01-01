Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796074;
	b=Q126aL96AroA7s0ZOoyZwx7sULeKA6CTJ7XiWXH7GKAkmt5jUjQwS9XOqX0ddbGvvsMF
	 d5Q5ANEFkttNgIhKtbYiu/0StdcPph0auUj6aBpsy620lWMV1ASWtCJgzTqk+bTQ5etIS
	 JlGQc/72Faztg1g36+nlAKyuir5/hN9Lf5KGelNIE3sBqd4vv7nf4ez0dKEtH+jgsApOO
	 N7/MI8216dCVrRFIRZbEqn/XiNbfZWZsdl+YcUMwtKYjuj/PNZkHPPk2VLmeL1nQWTuXM
	 XR5Xj+rMLdrp+322MdB3E9w/lDkauqlAjAaVZTJeCZ0V45YZ0Tvoe69+RliBMiD6Ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
	b=RPN28K6oxJVyJNNqa0g+UepRItWWY9ea/3EFPR/GZgd+bz+jKCFeZX/VqHG/Ug1j9L7m
	 QqfeFS2RXAPWuyLa+it7oLiyJmYkGWxdGi47m09Zgis0WoqbuabPvDvTRGU0NB22pkvvv
	 K6OuOoqcPh7jh5/EHToxAzn35iPZhjNYkuYP2cINlteWTuzUvgNCqKM1duNsOe4Pdnefx
	 HIHS5rZA+ym9nHz0/M5H9q5SVoVjDJtlCI/SgLljN/I6rUAC2VezQphAWL6xCf14d+WKO
	 XMY4eaSa3VrqRs8kT8vtJs6sp7ETk+GJQ9X4GXpg4jkd2Bha6Mkh4O/AkVKAXWz15uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="agrV3Z/H";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C59606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agrV3Z/H
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso14513872eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796073; x=1799400873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=agrV3Z/H3i/EUI88ef1msZMbZy3FGFq0zpLenXqD8YnZxK1vPNst1Y8PlnDpZxzBAo
         FGUct2+1UzAg2iAVhaaurBSr96J3v4zRdtSzXGAMpEL3T5o1tL3/AvRAxmTUMW57cr+m
         eKbhJOPfvVR5vN65Z8rCjIAdv0oBgWqITQZrZqupgIG/WVdjaphVDC8mDgphsuryema1
         NdRnD6+1T3QSmc4008+ozkhC/j4R4jKlQqSSSlGBmTnRsmLveCHSAyo1/CRZG03eP8RC
         iOONHvSYREUBauT2mxOmEEDE3BZI3ybHaCHChY8rO1aFAYgZObdNUw2uDhNUa1Y/bOyO
         fwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796073; x=1799400873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=Az8uy+7XgBbkyHn6z5yWkiXsYaVvXo/k+DojJkDShiKBRj3c50Bvjub5D43Jl+ohkr
         +ohBrJyIo31HqECGwl8njmetcErmfpSNEjEqrNauGwOvAeApxUOpgNmduIhKEFIOBkAq
         CUYP7mrWGFK09MRlok5swXOBHQeH2syB71KOpt25o5xwo7YSs64QqqnIQ86EZ9E/fVGB
         0H7mcshVmh4Os9u2LmhHWgxqAJb4mUW+zLNpXnXQX8XBtGqn05ytSsgFw52aseSZYYAy
         qkWpSz9+S0aAoEiF7+O8jZWEo1WW1r3hhMhQiMnatsunCJDW2wj7fhLNN/5qsTDTBxp9
         jf5Q==
X-Forwarded-Encrypted: i=1; AL+hErF7RHhfx9cvE+cRn3YTT8J9sZWA2NjmJVizpI2f6r5P3N6spqhjTMhDmawQMQV6+oVdPR5qx9hA9a3/r3tOoXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm+sM+grjSUSuhjX9PjNOHSqXA2vVF/lOyYNjNPzrbU3heCdWL
	KTvHwYPfU2axGT0+Ky8KMPFdtZNCyYWE4DBJAZXEcEwVBUK5SnuSe4sA
X-Gm-Gg: AZFdTZceLDyLi9j65cPXD99fcbEGiQngY+Fk65+BV9IE4f18k2oB2BkP5eVJKu5HMmr
	iqgAYnZCDuc1xHY4y2A92XY/mGoz/W/2/qyv+bjGF6/yzUVqUduBpRF8vsMkJTDspjMq8Mx1LhK
	tjArrF72GUaK1xRM1gwINYPSbLE+FuOp2LcVpbuK6oBxZUnwjCYhzIKjok+uMXEHkzSCLm+QgvL
	yJe51LjApHfngoWhM5zDz94Y8aM6508WSpiScsFaxdkzqb9Xqr4Ab7HX4nK8BAcD5/unsCb0PB1
	d4hjz+X04OmF5X1xmOse9X8UC9Z1da7jlRfWn8bpM/m8NNBksjCkgxHs/5zlNGJ1t9gAqf6bUs4
	Um2u+BzN0RFNBi+nCPAPVug6DQtTLF7xeidXxrIaIKknj3A+bGfI12eyDh+r/BKVHJEypF1XlJY
	5L5qkOWg4B7x8iSANiaqRlzk4PemGtmGdAHqxLQFKvpE8ePD0Drhx8kJixb5vO13htbpumNXhYT
	3KoVvrxrdKoOwZev669K4uq5QgdKLmsCiXkZ5xpOrt/f/MokUG7QGXmogo6DijeWmNpITT7aISV
	1TplP7+8mKNNwW6k1x+sfMC7l4wnpnqoQu9EVdjIaHAU5A==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr44880603eec.6.1798796073346;
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/5] fprobe: Support comma-separated filters in register_fprobe()
Date: Fri,  1 Jan 2027 16:34:18 +0700
Message-Id: <20270101093422.1854878-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

register_fprobe() passes its filter and notfilter strings directly to
glob_match(), which only understands shell-style globs (*, ?, [...]).
Comma-separated symbol lists such as "vfs_read,vfs_open" never match
any symbol because no kernel symbol contains a comma.

Add glob_match_comma_list() that splits the filter on commas and
checks each entry individually with glob_match(). The existing
single-pattern fast path is preserved (no commas means the loop
executes exactly once).

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/fprobe.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 7b34a0fc8e6c..b2c039ef8b7e 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -816,12 +816,38 @@ struct filter_match_data {
 	struct module **mods;
 };
 
+/*
+ * Check if @name matches any comma-separated glob pattern in @list.
+ * If @list contains no commas, this is equivalent to glob_match().
+ */
+static bool glob_match_comma_list(const char *list, const char *name)
+{
+	const char *cur = list;
+
+	while (*cur) {
+		const char *sep = strchr(cur, ',');
+		size_t len = sep ? (size_t)(sep - cur) : strlen(cur);
+		char pat[KSYM_NAME_LEN];
+
+		if (len > 0 && len < KSYM_NAME_LEN) {
+			memcpy(pat, cur, len);
+			pat[len] = '\0';
+			if (glob_match(pat, name))
+				return true;
+		}
+		if (!sep)
+			break;
+		cur = sep + 1;
+	}
+	return false;
+}
+
 static int filter_match_callback(void *data, const char *name, unsigned long addr)
 {
 	struct filter_match_data *match = data;
 
-	if (!glob_match(match->filter, name) ||
-	    (match->notfilter && glob_match(match->notfilter, name)))
+	if (!glob_match_comma_list(match->filter, name) ||
+	    (match->notfilter && glob_match_comma_list(match->notfilter, name)))
 		return 0;
 
 	if (!ftrace_location(addr))
-- 
2.25.1

