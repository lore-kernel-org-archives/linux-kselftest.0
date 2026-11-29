Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924838;
	b=xyC+DLAWJZknN51G1NqyWpU7EU4EIzfoXWvFM2x/22yGXbhoZw3Bre4RGRyvexsrlNWZ
	 Y1wCleksTZh5ufYaSCC/cpYs1OgS4G73cZVBMtvziOmvzWqMAhIlbCqR6NQ0nLnrnFzu7
	 lZEfOxp7IXiflSFkDWS+RjSZGEvUfa+Jg3BQZSo9cnvi5P3igrLeew3eCbtLMC3D9IVFT
	 U/fN8O9LfgKhsR9xh4m2FZK+hejhO5cLEZML3OR5xVZ/IS2IUZwRGwo9nshtCA29IBEaO
	 tfb8mQco3s+7uWFaDK62VsQGhJa3vAhOpmqNvbOis3YFQgXBSxY23/jQoc5a/S5bgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=FKd8H4fcE+6Khiw5/M2Wz/x5Iypnd/Oy33JCW40MI1BhfLic1pPdCnxmDdUEm45DkuWg
	 5UipqjYzkQ3+6ikGp96MXei8ZVdYh4gLZav2+4p2Wibr/DVTTiwkUleKtV+m8E/5IOcwq
	 RuNUrLzRZfB1xkMIwzt6eL95HJngbAaxxj8ef1BJszwqpvfEdy4RDkq8RdsmoggEAwBqn
	 xoK4XTl4eOwKZZsObCxvARaNwo97aCvMaEoW7SLX59NsiZ4vVgOsns/oUttivM70FjBES
	 m/IRWw528d7c6NGnYWlMRXrvOUw/Zs2KsbPdSndchuGlMezjKf8kM/drXcJDzl2QFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srlJFquY;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9492E606A326
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9492E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srlJFquY
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949680e6d82so974363485a.2
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924836; x=1796529636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=srlJFquYEPDIZ7NqyN4zntG1HS2xraKVWT2AQfafSrpa1LAVCUBHfqXIx1goFjXUDg
         l/r2aL32j2BbLw6gM+B8JlmZUF7Oj3vYCziXyEPJ/qXsmBih8u78oJqpIif4971Uyl3n
         +3agIAAe8tMxzzm54Jk/pV8XgYJXfjrAWFKXoBS06u0IgjZjA52gJUCx3sZLcgwE8NVN
         3X8JJGRYVdNlYjhfWUqpWaWFVzp6KAY+m3jNP3flyL+WROolpqeB30kqPzEXqUrrFm9q
         Ih1QabklPpV6c/vemGXmn7QXiQJPRPZ9YMQoYw9nZnKJ25fy1HZwGUauYfGkzq9IAtgh
         X3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924836; x=1796529636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=lIusU0Mrhb2PmkLM+bZ9bEVtNlypDfMTO5SBGeNcoTrbzlQoXMc1u2U/eVr/1NWry3
         zJbghzVqBl3Hw2/x5qABavBp3ITqJNeAeP/Mcj5GoUBy8B0qOmOq4EVkeoqTbCsXJ5NB
         e6fQWLDXGDZkLcAga8+r0oezY+mX/o8aiFby5EuFD7QW7NuJDw6AxoqXu/YHJpg4g3fj
         g8+e7YtSv/300OtLLL5kZ7XqDwJPw9QDXODZ0wv9v4IkP7Qy7EENwaKvuQZZpQU1u9gQ
         EJF9osPpkcmBnVzqt5yR5WCLuM+x9+ZqHM8dRP6ta8azNX4K/oekOuh/6BWAbEFxNfdV
         A7IQ==
X-Forwarded-Encrypted: i=1; AL+hErHm7d2W0VkDgdKNLFwqunkyYJLeGbuj+Hxi6bl+6BbhyGFL617e3ejAZm7CsTLrdHJjawdP14Nj1ZUFpJ6+hzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+az1e108+xp6jeINlv8Vgboez2YJzh/ZFCrGB+6zsW6oejJfN6
	Y436H/4qKOPJySa6mbggHvESAtLC2a7wtLjtZsKNb+5Lig1ygbVmtYDU
X-Gm-Gg: AZFdTZcUjXs7vgq94R4exBsbtdoyxT52z2a6JvI9wpwcQsB6rFLbfEMnTrkyFlUblpm
	oxd0CxAIsb9mu6ZH7SqEOt7Cfdnw+iub62fxXXvcGThRscVrqbqhrvPiZd2N+Fg67MsNzrzniXH
	lKU1vbkdBGjAQ9cUuTPxm4sU/8+rUFjLgozI90sSf150PgdWsT9t7DzpizUt54Qd2SZTWvb0+Rd
	tQZ3NInxepTdvvBmVVNwaCOiRdAN5LFaLUP9qKtAwAPgftB6bYpEzEtIlv7CfEL3IvBaEaATWUU
	jS03wtHgCSevsZuXfHRZFcZmW0KZj16U41IqDgUNhz1LnH7GMsLenH9P1ZiRGJadfzlDFn0EtfF
	UZbYBDYhpEbPISBkPYnERYB3oYQYKnbIsjgRGi5323HeB30YRqp8S1m4GiRa9y5zJ0sexlmjcWT
	BMa2VtqQq0CX4woQdhsSt1qwj6E8XnRHQlEu/zmO+aHS6XtAe5aRDSn0ELoUZyYUs4Wnqn73tiB
	vi5AToNWKmq2Zuaf4Xpxk/v81kvTJrJ/vVEwk1lf28JuVr3Hg1mUxzMRWPKxlj5gbiyxOvprOoa
	owRdXvaqnOwlo9FhmkNVPNeL5FpeM4GFTp3IzJaJzu6kGtkOiHost9onWLUYv/cMvxSb5Lz9U/4
	GtyJIpvK9UmvtVueyqAO9mqaTTw==
X-Received: by 2002:a05:620a:6886:b0:947:7f5e:2b63 with SMTP id af79cd13be357-949ba99a9demr5135274785a.34.1795924835652;
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb397b4bsm2219730285a.21.2026.11.28.20.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:25 +0300
Message-ID: <20261129040025.37113-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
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

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Probe the permission for a PROT_NONE mapping at the
start of the test and skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..5d9dd533a575 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (proc_mem_force_write_probe(PROT_NONE) == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a PROT_NONE mapping returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

