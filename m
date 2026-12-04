Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405546;
	b=sHAFDw889CEfzyyKe3iNH+QHfkLnRAMpl9YFV167r+4Yg6Ch0xYusPXrmTsXJ0M+/3NS
	 YsTacr69Q5/Bol8tFE9BAVLKDCPLt0CaWx97xnWU36xbEOqQn6dsiGyycFp9MjkAMElk8
	 xrOwggnGG9EMQ/7rNlir0WpW7/r+7cEEzFkEgGLImOidJRW7H0beCtFB1/duZkHhT1GNq
	 CCdLzr648Mc1FreALZIjOJCrRY6hUX317KtGQgGODtLEr5L/8Rh4D4vUeTAQOHS6RyIqB
	 ln728CpLDa0pZa/iQQIhyfBdCjBKve0VZLutac5qRF0KJcAFtFNunoWSEaR+JsGZ52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
	b=KttR2kaAQIz1zpMO6elpnT+2RzmvhrxKahXxnlePZYBHNW+7X76yFOwSHeyhbBumnTYU
	 KBVtP0bA5djMBF8y9J3cnFCue18i4+nZDvFPKRmhAfRSgdEy4Q+2sWyBXYctVX7buRG0U
	 64eyqIL6yRyj+HwGFHE0TuuzLlySZPb8C9sUdvamYLqptcNePdP9ct8WJNEBgbnOUluyp
	 +EQpi82YPdtwLeMXNP0PE6LnaIuo3qYrevNLZVW6xcWQ0eIPRgYDXPYUZ8HNSl6kpKthr
	 nDnVU8Theav5gwc/DSwj9QmaPzPKAhuoICP1k6XKEvSVX070KZYirMXr7TBgKzso95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3jr5C4J;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EC2606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EC2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3jr5C4J
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so808920a91.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405545; x=1797010345; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=g3jr5C4JaJBDDUFFuLvU+nuSm34jnnKu7dAPubrigNC2+aobAIHRykXASX2QZBnQNy
         ua7ISlMB2qkwh2rFyN0V1pAT6H7FVn1tG7FpCp5TVJpJO1i7Z7omtcgW7hmDTjFoYXSX
         IiaakLxL935ohk8q02n5WopVjEAkw/1cCFG2b//viqADlmZ7KR65FdFYSYBWVD6Azdcm
         RcqElHESC5WBTeZJwuRETPPGy6uOtrkbcBZAQG0EYlHUW6IwW7UURCDt1vkgMsegxOu5
         GrWxR8EFnNyE+AVtlDlHmYx53M9IoBWhmaIs+XUByw8onYcS2H4MUbLAy9MCKIhX+jCm
         lAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405545; x=1797010345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=IJLu0LJMf2mfThdjAUYp4vBDuJZBM9I2UaGgIsPdSxPAUKiKoJnc+JPL2tWokxOPKS
         OGMxxR83vUb4XCDRwf54B1xRPjM+EKXGQyQPOTnf/2KYoO8R+y08eq6FwTAlhdPrY4B9
         QEdDOGnKDafKNvzK0Jw3rRwJeMJNH+Q/bqr5ESSt9CRlVk54RzT64IcBxg3Wb8wERC2+
         OslkRSzGLgRA3bbryZY/d81ipCcywGsUfAoCxXgvbjM7P+61B8m39laWoVztv6BcENiY
         oWN6G3ItnCDFO+uK55N6jOO0I/jlgddOWlkx0UqloNcuB1EErr4LY1Oc8Jkk6NNDlCa8
         AyKw==
X-Forwarded-Encrypted: i=1; AL+hErGfwYN4/RjpuWJcB3DD/wXtN5vibTYnmYVNN6W611Iw4woQlDjn9lO3OVgolJX9/wHVWaMcekBSvTGD1Rm/DKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuBYqReoirSiLTZY5+p0RbFFltyeXZnWscsB41+jL/HDTbY5Nt
	adbh8MdzwPxJEmAWrz7ESQ3PWdorX8RUcFEZAhx98FUTZN0PqCEVjw4Q
X-Gm-Gg: AZFdTZfslM8kI9J/c8E38IVW7kv+GoQnn7XP3oD9moEZy39dhI2slPVXxMCtQcs7q3a
	Egj8lUt2sHhRoTqS+YuLA4e7rzDbE5Cz9OEEDZ+7iLe5yLiJL8+ab1RElf1AZY66aKJX/uAxzLl
	S7fHlRr+swHif7zv9aBsyRFmLDtb7NpEn6kwfPwrqlS/6q6uVnU61j6kGVZ2N/njxWyVknQ2Khq
	Ma05+8qji1YKuIGcU9r9H4POwQER9OTdt6MOdT7uzLpTCwyHtX/bik9gjhLyu6N9H9QSU7VaWpk
	xpjEzkoAM2+aXT+8dLg9u9wmW0DrbyPUSKKxQUdm4En8qPYnXR8NgD5ynArx6mSX9XBZvxWfrJk
	RR9lWqR1XawtP/ui5FQvPjb/GTeyB1dQIIBJq/mQ3c4wXklPazQ2MtTgTfVmYxKVXR4ovxs5GD7
	tdLcS+/JI/3JT+CkTasDwL8gAzAoVSJ5zXNpE1plT9g5Ou+dE+PUwwWObFMzzyfOuoV1TMFAjdI
	2q6dEz9VVdIM+LOE9MdcJiRA7cTKvnE4U0wxvhBAuAclXF6McxRsbayuozakJaB5YhZ6Pc9WqI/
	pRMZUoY2pG9btu+ehSiYReLDIFVrUJDUq044T2M=
X-Received: by 2002:a17:90b:3c45:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b5e0636800mr2515604a91.25.1796405545185;
        Fri, 04 Dec 2026 09:32:25 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:24 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Subject: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 05 Dec 2026 01:31:56 +0800
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtowxzSq4gfrottwKmkVgbFu
 w/2DvAaFjGVggEamlxadN8wgO8AY563JKRvDIDs+OnZ9ZRrknN9UcyzJaFPXU+lmGyvB0VmHh6
 9G9zisQM8TBb9/vdxuu8fLdv9gW0AAAA=
X-Change-ID: 20261205-hugetlb-charge-multi-cgroup-c222845080f1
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

Song's "selftests/mm: restore hidden hugetlb reservation scenarios" was
dropped from mm-unstable because it made the hugetlb category of the
linux-mm CI time out [1]. The time goes into a 60 second wait in the
cases that expect a reservation to fail. As there has been no follow-up,
this series carries Song's patch (3/4, unchanged) behind fixes for that
(1-2/4), and fixes the multiple cgroups test it had to leave skipped
(4/4). That test failed only because of bugs in the script.

Tested in a virtme-ng guest on mm-new: charge_reserved_hugetlb.sh
-cgroup-v2 passes all 84 checks in about 62 seconds, and
run_vmtests.sh -t hugetlb passes in 87 seconds. It also passes with
KASAN and lockdep on an mm-new that includes David's "mm/hugetlb:
various fixes (2)" v1. Not tested with cgroup v1 or other huge page
sizes.

Found and fixed with the help of an AI coding assistant.

[1] https://lore.kernel.org/20260714021630.1063823-1-husong@kylinos.cn

---
Kurt Lin (3):
      selftests/mm: don't wait for a hugetlb reservation that is expected to fail
      selftests/mm: don't use killall --wait in charge_reserved_hugetlb.sh
      selftests/mm: fix and enable the multiple cgroups hugetlb tests

Song Hu (1):
      selftests/mm: restore hidden hugetlb reservation scenarios

 .../selftests/mm/charge_reserved_hugetlb.sh        | 62 +++++++++++-----------
 1 file changed, 32 insertions(+), 30 deletions(-)
---
base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
change-id: 20261205-hugetlb-charge-multi-cgroup-c222845080f1

Best regards,
-- 
Kurt Lin <lylin1023@gmail.com>

