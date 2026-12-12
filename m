Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101982;
	b=RHI/MPVqpU1PWgUO9ACso1Kqm8VW8CkkMA/Z30YHr46IpykYuNZGI6I7qxOm0rSfozDc
	 KzzczgFKq0YACDqMD8TKMqASAAukMl/CNalR0CWs3L/dALYkMt8vyk3FBu8suoLqC0zSZ
	 Lnt9Dc8RJGRVrXetlOzaFyDujJpLsQ+GrZyCVmuglpU8Cp/ch0Fjs+2sCumDOdx3qF5mb
	 oTv3CCfl7ycL7ekMp5oZ0owJ1295lYY60vmp1/ivZP1t9Vp2p/rNrdLAHZ8Y8veanN6C8
	 VqL6lSFBDj1gpZ21ef/nXlhyz0CObubFKk19zHNrx3DmU+EBQQjJY0g1K8vB9bHvldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
	b=4CvI296C7NlseSDzq3gA6vzYP8ipwGfeizD7JZpQEyj9GaY5rpLC42OdCjwIXZkfPZd8
	 2YqBovrSeiDmUFArTtEE+qq7kJ2QXv1dBPU2SUWu8cC4iYtdjZ1vQUXRAczU0XwyrTPc2
	 KUvIq/38f9kD78o5YuFNz8FPoTEOeIpqcAciNho7Ab7hegiZazBl37zigIkrPId1gQPhw
	 kFhXGAre7ekRwI4gB52LHmASj9tykiROHlLJrjWkwTsLdQGfyYfVFUu20bCEscuFerOQT
	 hXyEHqFGoECOsrCzruGESea4JvjkED6TFyEWDV6aEq1GE1nT7cdEOGgnzz5x9QYfniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONkqmmD6;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4277606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 18:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4277606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONkqmmD6
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1396830a91.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 10:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101981; x=1797706781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
        b=ONkqmmD6d/T4kNq16TYAkQCjcV+eE6JrcUZu2ULDfm6UGPwGHjj6uNgTRSTMNH+WFS
         JTMZKnqZnb+ZdZkOeqQCV3bV2mAK5L1LGFlqbS9gubGHlD2FsDZB2yspz+Km1BVMivZI
         zXfh0BXLEPp7C1Dq+6fKRBSNVfIhI2ZMySESGgPCd4uEluppVT3M+ObPAWsEHB5SkPhN
         KGQIQQxD8o06o7O76husADvaEJJAdJJxCTJZfIkNKvS2OI19dXGbxxcWycq0U9MuE0hF
         xocEGGRL9A7qiajvwHC7Au1NVwu647jKUIjB121yb1bSUxUPZdll4DxR8P5eftqEXQx3
         +WAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101981; x=1797706781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
        b=nsf5v90TSY/kh7fAIEi1yjBJBglcf6pEjma8sWzEOMVP0V5dnlZkJSxqh30siokIQM
         MlmuC5aEZ9gVBBXsJf/PxPczRZO1c5DMStJdzMr8JlO9CM2VQNHYza64NF8hFLPOEHod
         o70I5Bxhb8ItHfmtCyyD2lXJkJcLICROQlXvhVTac/Gr/pbNTnv4FasO2rNnEfQrdNzt
         qTIerAOWcaCU+6+2JPF0Yd5RhU1WwTV4QizoGrOPH02b588IDo059nkztPtqP+QoQNHt
         3IQ3Es4Y0JyTfvAappur9HpuaQR9ojbiWPqjiC90ighVk/Gnx6hOCZE3wA5J57V1QqVS
         kLZQ==
X-Forwarded-Encrypted: i=1; AL+hErE/T4CEhxlVVTIQL5gPoE2G/5K06wdh3pz8yVfbSbfuQZjf2Xh79tb3/4y6Bgg4rT487/jvi6KPBRaMimGxlvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Es+DA2ibp1wbWLuVeXONTUJi4WOA5DkMyyBxiyYxDeKGgBeo
	WjZw5dG27CpF8ZkuOr5Lg8ETS3FJeVlhINSPwzj0XfL6ZSuJe266XcLA
X-Gm-Gg: AZFdTZffdzmypK8JxZiqpznEQ53sbcDASKbMPvKnXPOqLJ5DRGtLpHqr8Lg2nC/0VAG
	zZEClkK6CK4rq3EGQ+wL6Ze4f5C8bpzm05FnLPHksZkbvzAHFWnERCwrNuuIPqVHpS/8ciMNd0Z
	jrJqQTJ5fFwqHDYWRGwuEWZ7NrT0ySvw80BIRaf3ZsXVxl4S+BEzbHTK+H4p9I/+j+O6dldCxjn
	mg9ND1+tq9yCoGK0heM0QXZ7TaReZU1kUmuKngQhdVX0b34tT+YT68XKcha3uIueWPaMsZIOzzQ
	xMCm833DBgOIf5CxKivP0SO7GSXkGlagfR4wkXQHAcmzqIATsnevByGXi2bIAc+qpb1+N3yFdLo
	LPMImqyydTwFXJSKM9DqR4JAeFa6bDvdEg0zwdFj97EXPNhOWkdKPpvHG5GqcZ7Fp5/KoE6D2uG
	11qoQmvU1z+NavAB+z0MhZ3UV1cz07zXitHFJSeWi1nH67B5zqpqb/4RRF33FTOFpUk205uhYQP
	phEo7mx1NrVB2OQou/QOh62QbtcULVi8qlOL5/l0sw6NIAqQ9oCWlGSzwCraO4VzYi3mVOhBNA5
	W5HNoJFch/okQsAfD/PPZINV8SOOK0FEDqGBGWbaKbiGgSqu7uw=
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr1879551a91.23.1797101981142;
        Sat, 12 Dec 2026 10:59:41 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm5399027a91.3.2026.12.12.10.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:59:40 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	liam@infradead.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
Date: Sun, 13 Dec 2026 02:59:33 +0800
Message-ID: <20261212185934.4042112-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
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

On Tue, Dec 08, 2026 at 05:39:52PM +0000, Guilherme Pinto Barros wrote:
> charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
> hugetlbfs on /mnt/huge, which they create first. When / is read-only,
> as in a virtme-ng guest, mkdir fails and the tests fail:

Tested both scripts in a virtme-ng guest on mm-new (1bfff9916632e),
with cgroup v1 and v2, with and without the patch:

  /mnt                  without the patch   with it
  read-only rootfs      fail (mkdir)        pass
  tmpfs on /mnt         pass                pass

The sashiko /tmp comment is real: with fs.protected_symlinks=0, the
kernel default, an unprivileged process that puts a symlink at the
mktemp name after the mid-run rmdir makes both scripts delete the
contents of the symlink's target. Keeping the directory until
exit_cleanup(), as sashiko suggests, avoided it in my runs.

Not tested: page sizes other than 2M, and bare metal.

I tested this with the help of an AI coding assistant.

Tested-by: Kurt Lin <lylin1023@gmail.com>
