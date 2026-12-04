Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405559;
	b=I0oLSca26ZqDlqERPJYniunOSvR1JIVDHB5S1EiLksSkFETr5Cx1JSAH7mJX8yHwx+yT
	 xliM7bECpivfCKbZ7QVsvD61L5a5cSbUmuSZ7JZ/d2/b24m5a5hFFgkRQ1ggRGzlTA+P6
	 hzpySX9UHLfqOEgMUowZkDN1X3C16wulqYBz09pJwE67R0tSGR3Dp9lkX4cTclYHKjBUY
	 2GmNTcm7MuZIrcKoX4iorlcF1yiq2dwWZna8amRT0t8uNxC04vqhfo3r5TsvefLqBcLQK
	 4BZGxSpszYgkf0eXnOW+67FxI32i6hLRtl6/uTnNxWmR3yp0afo0sU4TTfhGHC94dYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
	b=0UNvP0h/pEPJmdVTqcPRtoA6lW6BiW+t5jXzBoBK052v7wWXjS7XLNZxMeJokJ0A6OgW
	 ee48MFS5DBBWMflEIQNW17phhA/T0+lF6JEsjSKycUYx241paVdxUt/JM3U4quqr3rkBx
	 9cqEGP0KgNUq1ABKhU5uaEKzF41jCFCtzyzeM4Cx0h46f/amybASQzRu0N8/NiCdM/gyJ
	 jKkYDRnAcoKyNjTWxh7A65jNePFxCL3k7RLTQBWwjFpNgQgUdL/YIgafSplIKsKg5I9VG
	 5v0+zgMd+q9rN/FGBvS/wgdsKskQXcKWeHnKWVkh2NW591L0JmVFpwsxNzgU62VOAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvWWoHDR;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68222606A334
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68222606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvWWoHDR
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b402824d07so686978a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405559; x=1797010359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=WvWWoHDR1y9T4G971L9gjUAf1esbccHUbHjN2PjDN7atk7/kflAyX8whRws7sidWev
         jTZtrAERqeFcOBMNRtSL2iXtkQinyrzCAlBlCuQWllk1ZJs23lJzeZ1N9QiA54S3dfHp
         mI1SZLndjNhq3OLfGM00fQmPEQrHhHciDE6zHGSwsQKhrvuXGgQS0h1/AQ2HF+SUwVFr
         UZb6hjmVL0ya8qqd3XiSxAr3SF/ePRPKCiUcJMTlyL/P6fBXhOOsUXBOCNT9iGZUIY0g
         hbM3M5DV6FMXjiYUHB2Wyv53A0ZSwiVagv4vzxMkIooeCJMjez5qc9Buei8uFGRHADmR
         Ytnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405559; x=1797010359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TyiC50bj0ooGKewI/YKEN4F6sVr3G4rqoQOt6YU2Dc=;
        b=iDKTBDAEwhN89FWi0tnrdqTzWDvORyoRcSNn/vYZbwRXqC/VR73fhY5qKf4y35uMGL
         k0SvCq4V8a9biFUpuEtXU1HFgoNGSwo0kUAyXGQ4XBK6gd0GAUFhdAM+CB5n53fVyCKB
         A/w3sxJpCXrYmEtjLxShLIRYadUhfzWB3VR1g9wqB1y92n/31WZLgBmR353QmMwAMDRc
         FdsoesL++1xxjkiqGgeBS//z9w/Uy3afqWF26JbIjnvBKOLUxjt7MEjhsNklT83dB2b4
         eOJ0O0mUraNYGirNtBnWJPpI2AK/OskqchHocciuZRknr+9000XmHP9x/+Ma+Fp7Ran4
         tj+Q==
X-Forwarded-Encrypted: i=1; AL+hErH5YbgzUDGSeFz3Mwx3nmFZ8eaMMeZP6/c1PNYNeDp8ugo7lCFRaDeA9XKvr5pqAe1EZFthCmLVHEhLlUogdYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFSaYrNZmS2vXGAmnz6/2Dd/+MrUZNLoosNZzC5aqFQXvK/2xN
	Xlpznpfzh5T/E7vbxEw70ltTFP4v4FD2hJ1ioejJVElhbME5LIclY7N6
X-Gm-Gg: AZFdTZfMWNH+l0LqBTEiuo/WlxOVb4pQ/fEg8zBvT6gE2hazyNzcVrCbPIMvp1l7fCQ
	CMp82V3mV6Qm5f6x5UkkLT2VdrajuFek3wfEaSKQQ5mNVWe9dzgF+ZYJpBGVfySdygnEja7Zzwv
	sjpw3SFpAJAEFhlHCSbzRei7lPi9IeXHC5+E6l/HVqefcQ5K+GSEhrtVm9sOglphpmoFf+SKM1K
	e8tK/p/nvVY85aA0isuwN888feffLe9A0UgbRVHNThr4PZv87KV4jL03TDdX8JgSN634h86Yyu1
	BBpAXwtn5/qH+ulaSxWLnwbjUKDKHsEC+vVVQbiosgLKR84RDkjGdJals6O/uXWT2tsVT0aUUge
	t6+eehNsnfotcj8hmxMjGPDhXgjLufpFoR56+1kD2k6oIbJLKIsPNI+KpewHheLz1aSOU0/8Bku
	KH3/HhcpClHThWz0ihL1GvdFViQ8XBT5oDVCucV4wBtVd36bVyf+LiEJKcXlRYDoMeWm9TtdI6J
	JbpVaoPKqqQyKaPy6k5It8ELTgzkGo5xTQCjLouLm6fFYNVpF5t9ftL573IgjSJkKoe5FmnvjQi
	eGJ1QqN5fmxuY3NtgBdTWwwoXLBOlzT3ThnsvQ==
X-Received: by 2002:a17:90b:280a:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5e0649312mr2356472a91.17.1796405558509;
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:38 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:59 +0800
Subject: [PATCH 3/4] selftests/mm: restore hidden hugetlb reservation
 scenarios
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-3-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3

From: Song Hu <husong@kylinos.cn>

A stray 'continue' in the main loop of charge_reserved_hugetlb.sh made
the "more than reservation", "more than cgroup limit", and "multiple
cgroups" scenarios unreachable, so they never ran.

Remove it so the first two run again. The third,
run_multiple_cgroup_test(), is separately broken -- a backslash
line-continuation breaks its local declarations and its hugetlb
reservation accounting does not charge as expected -- and has never run
in CI; skip it explicitly with a comment until fixed. Also correct two
`[[ "$method" == 2"" ]]` typos (harmless empty-string concatenation)
to plain `2`.

Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 92d6a66e6a84..e43b7bc1ad1b 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -450,11 +450,11 @@ for populate in "" "-o"; do
         fi
 
         # Skip populated shmem tests. Doesn't seem to be supported.
-        if [[ "$method" == 2"" ]] && [[ "$populate" == "-o" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$populate" == "-o" ]]; then
           continue
         fi
 
-        if [[ "$method" == 2"" ]] && [[ "$reserve" == "-n" ]]; then
+        if [[ "$method" == 2 ]] && [[ "$reserve" == "-n" ]]; then
           continue
         fi
 
@@ -507,7 +507,6 @@ for populate in "" "-o"; do
         echo 'PASS'
 
         cleanup
-        continue
         echo
         echo
         echo
@@ -525,6 +524,15 @@ for populate in "" "-o"; do
 
         cleanup
 
+        # The "multiple cgroups" scenario (run_multiple_cgroup_test) is
+        # multiply broken and has never run in CI: a backslash
+        # line-continuation breaks its local declarations, it passes
+        # reservation sizes in bytes rather than pages (unlike
+        # run_test), and its assertions compare page counts to byte
+        # values. Skip it until properly rewritten; the two scenarios
+        # above are restored by this change.
+        continue
+
         echo
         echo
         echo

-- 
2.56.1

