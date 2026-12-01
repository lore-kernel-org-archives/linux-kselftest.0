Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152618;
	b=Y5bTaXHe6H1db7lJEFALbMm78ojgG4aS9WFBZbfQGtr/Bk6L8YFbBkv0CGza6aXKvcse
	 j+iLvMSqp5f3Db3P5Fyw2vEPouplP9g6YA9lZkytkwEVdiEovutti1bXu7YP1EJt0HUg3
	 dy5PVDG13UwQCbf0PFvI4+sTaVBAVMG2h4GNC1tbwwuvt8gF1nNQUlxUvMW96KWoMAtv8
	 z/tLJddSlCJBCTZIbtUd68uY8KBqZs+xXesQbLgNMGmKmfd0Szzevt1HSwII+PZEjJ65b
	 +4oCnltPgPjbATt0/0wwv/pGbZHq/9Oa+Ccr31zOLhKZUryRvRtYEVOVghUnZc/Y/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
	b=YB3Wv2qOBN7Y7nHo6gaCV8q6IrD/b+veYVVf2qRcjsKIBIJbIdtSAhnnegOTsCTwCKPY
	 Xwv1RPRdDR41gPmUVvlpdUiZQ8eSWJRkIlpHciLwErzrh+iQwbPn1tMH/H+0fy21ZiGLz
	 kgrlARDkjddIAKjhVzxPeOxRzxVuxrDmAdl28mRvNd7+fPl9/QygiLle3hbUboi4eJuks
	 J51gu/oblNT8ope8DVC7te0kcA9eEtiUzmhAm7soUQ1COf4kyLoXisv9ZEvKxbIDNLHOc
	 qY+wlTOjeeWxQ59bqxToIXTfdGk+/gNtL1zvS5i4oJuZ2GUJM7CSnT6N2SryjpR+2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyn0wcy9;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF20606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyn0wcy9
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da69e7c31so13848333d50.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152617; x=1796757417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=Zyn0wcy9JWSQdy1AKnG1bA9VevbKIWTrpcHRQIbSwyk4VbDqZhWGdR3ByJd7juk+7u
         cvL5gijPRzpeuSfAPBuzYZ8ES2aNylduaTky9ICRFz4gUOMCu2QGB8bBuZiEN+zcB2HE
         KVnX+7ihmqkLDXR3Uf+KDfPpytgYep/wpn+4dz/RC5f0pPzSkHbDNKvhp9Ry5YUeUUO9
         eqLCz03B3a5uSIsRso/FheG1kXiWhFH7V7gKYSm4fpUUIxdx/v7hxkYLRl1QHQe6AB23
         y6SWO8lzTg++nA5n6qZcgVev1UtEVvY35YHiyvGOEhvqk0WmsZvcKAHk5SzsLKDV55t3
         k6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152617; x=1796757417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=xz17jEAaFcM2gdiSOkAVjNl6ILna/UGNR4tm8OMdWuxfMrbrT5qHdq2o5aXctppa8C
         CuR8+nXllKGtylZDUynxBOV70LNyt6Wa2zkHwH2HmRWuDbGn6F8nk2jXPXGrrrphtLPZ
         tbKLn56EWFlb5IGS92urr4WukCJ1mhVott3S+oSHcipqLHlyzuCuk2CQICM0hi2I6OR7
         ty9EEwvPasqnPskR8UNR7glB+w6AMunz42J0Uf35bA87Sx4ojsT0JgE90PxBGnQnyhhw
         O9HQEJLXS4qi2yzOQZoMKwsOD4fP9GpYGaM+OZHistCeJVRE+E0F2JkzMD7O9B5IR94n
         4tmg==
X-Forwarded-Encrypted: i=1; AL+hErGXIRGTK5nSgSHtybBpry+Z7AIS/ZHY62YGTVRiszLDnXV2dn7uOLDdsqWcvsCoPWNdjp9grSrKCpJdxK0Nsdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dgLkmKLaJMokLt+OB7Z7Y7vLtZJTwqqQzGElwvuT6rfyAXbZQ
	cMOoOxDe7lSQZut2C3fT87qoZhxDNyTyvtPPE+gBgEOyTwr2sxyRDXGK
X-Gm-Gg: AZFdTZc+WevvYBeCemZTCbnBTebtbpmY0cKd3P/z+sa+LdzmjOjcGaLtNk2xxNQlFN2
	gUF3mrq3B/Vm1TvbK88s67v9PjQfneBburgMkFZxlkE+uQw44GZVfvG3/vOwvyydRCbOEet9rgt
	/HUW/30AtQ5PFZdM67r0HLOopaWlodubRQghtBxxsE9vJGdreUFXrAefUzw+jk+unUWqYYhxFa/
	Ttj2FYyObvpf2RaMMj0958gYzG2K93tSVx7oxsgaCEetlwJYAnAIZ0YCfNRClRSix1V0/D6FVOz
	fxJXNvILOH+5wZ2NvfMN2PIod0jjxHpm2isp9Io2dxz0IvemMn5z5ycy6T0xWGlm8i8tqfHKevs
	ix6vWgw7eltxONHaBjwmvZRty2VcpwmfxmdAZ1k2CT8m5c3P4KDMOtn5KeuSmrqA5ogte1Et7xH
	I5s/DfbluaC8dLgE+H49XSiVHDA+ZDpqmXy+PDNpb5N95L0gM+EaL+5tml9GO+dGNNguDjIXT0y
	m4v0DTfHzzrz1cB/1f8Dm9AgoMqSBqyleMdQFsaZQGh9p+0gW+tJWT+rDB+t0kBez9glNDEVajN
	5xrMJ0bj/tf5fjnflB6Wt4DOaihAo4ErKcjcasNLEUFRdBhSoYsBWxWLdxaRmbhUSML7tm5tbQT
	0zzixQ52o0t5a05xQjkUTq0Jq0g==
X-Received: by 2002:a53:ac90:0:b0:67d:c14c:9f8e with SMTP id 956f58d0204a3-67df4410ca0mr17055238d50.32.1796152616610;
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b3a0csm329728736d6.14.2026.12.01.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:43 +0300
Message-ID: <20261201191644.44219-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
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

test_prot_none() fails when the kernel does not allow forced writes:

    not ok 5 ptrace write failed

Check the permission at the start of the test and skip instead.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..e21037c9bf24 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

