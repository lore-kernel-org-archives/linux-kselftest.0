Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103583;
	b=ttudos58eXJQmUfsJuWapIUqtXCerS7FFKPK+n3uzKjjy5sNumWfxmmnlRw+K1ODcz1h
	 /Wlv1YZrlrpMriKWcuRYR4Yy3kb0G67JaN/5SvYaPedTKUy7hmXjJlMQJpU3NMeBw9cYW
	 cMD0mPgNHleKH9zZFSQjANphjlDZ++0rMB/igm2q1yQyLm9GVexfZyEGjQGXFoVpnU3b6
	 os+6Fb1UX1oR+PrGi5hWGR7g1AwfzufYl8XF2tY3k+RM59vDU6VWmFMhUWko2O7DsCXo/
	 ETYb2airQZdBlqyMHFRFFnfZi7cnXfF/OYshbuzD4VaP4s6SmNwQWbWXCuyU80/RWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
	b=cC/9i862WGiBGulXl3G+0Q3WP/0f7JHtGKimagiAGFSV/aZpP4bFCnmVMDqVvDRT1o9a
	 FCVO7SbETfZtZGp5deTZ8AkJixEfRfymVgJQyWSoMyx0FcOmHA/kiSef6Ga3Z+3kN+848
	 LL+2LSlKmO1yG7U85rtzzC8e5+tX/u1olF7bDnLcdUcHb3Ikzxjng9x8x0h5MxpljvF0Q
	 dUcnfFH1Qhg3bL2fcexVuCnlv/DENsZFtRRtfZ+VLkULir0h8EOdcFgD09IGSLC/v+zzA
	 X6g9/EAVnjf12ZMntaYNGeXR9Z3qWJMDWmhXuUhFrXnEvGtwIsFQ2sIVRLbFN+Jq4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IJ/iamnp";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611B606A33B
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 19:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6611B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJ/iamnp
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921e7e4b493so28388156d6.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 11:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103582; x=1797708382; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=IJ/iamnpnv2Pxzdk09cDIpzo2opLDrEYjlI9OHs/2ZLsAJPb+oc22LBPLipDvOcvI4
         ZNZlXqHbHLBE0gF6EgyhJYq7rbV/TiDM18Gy0ey7NU/O61flbvyFZbeFAhCz1f/TNhbj
         bgRBxGFQM8nsn8gtOoFKoVBMWGHa3yik9gylz7ylCGydVUMespoNUkZW4QgvvVlYOs7N
         xgVh4086cT2L5NiPVgVWUXknbaoKg0+zF2eP87FS2k/pCtJUPNIvKz1NyNQ1HqUSbN/1
         x3QchwG/Fa5/oYqtTMermm2wy8BVrtxBu5Ba0X4BnNRPAkJO3NkDk0b0OKw74PmY4hwl
         lTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103582; x=1797708382;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=V67vhrj7dZ5RwyKBkCB3QaPwF46WNeOqgzeLYGqrcDh0YuEeAfsy1u+o/43Zz1bcN1
         4wFQc8ylJ5GL7U94NRlGVqCEU9umti9qN1jU6YCQhHjNzAbjQnzs5D4I0NPqEqKs+EV1
         jKMeFjCx3s7yZlSo5yFjLqV+XeG44lRIKqVMk2m3uqXLUl8eY/MVOQaHWSqjHe3F0AmX
         xD28j3wFuXGw85zQ6bzozyCacB9mp3LKOCLt+3dv8ZR9T1u08NMMfvKpwK1Cgr2CWlHD
         PDGNAJ3Q5RNGB0ky53Cn2grdtjQU8Lmt9rD/sk5VP93IM7qRNO4dUamxJYGOneeQnS0O
         Ck3w==
X-Forwarded-Encrypted: i=1; AL+hErFOIos+nhJ/dQ5A37ZSEurn+Wik0yvC5z1Q3n9HmYU2mwrHtOBR2OLQEfwWSKVgB0PI6ziBmUCtGn4Iy2kz7n0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3fb/xGeAHec33cGkc9ib3tQ8m3k9JxkoTPnfFmzCroWCwxHGU
	u+HEfVV2fzhstKd/YUdW1vyr6vPmLIOT/h8ECGCjKy25+bluUmNP88RS
X-Gm-Gg: AZFdTZcWoZCEI5pHJiw5hjuppZ1VFdG3DmwoTDREqAKLe30XsBXKtaPGLqddjigLuzB
	Gp4kXKcL5FKGsPD3OpkICYSlcZo5GgBhtM7ozRy1KlhcOU8VQyfB9Pdg300nbOm1WIVU/oFJyOK
	0JUdvhuferP0+zip9wxTfFNtPjOrI+ohFzm7CiLSAKaUJYUArOHavObvkZoLhNOFYGK2a5T15bS
	MDT6Xvofqjr7M8oh9XvpHEqGBX4Vx6QjPW0zZiAYvhz4K7Q1fGWfCQKHVKmgom41BIF6VyVGhNt
	4y8nV5j9LGn4bFu2bInx1YckOcieo/SArJIZpybb0EZmjnaqur3u/lT7nUdPbyGOdVfrXOvEs9x
	slkM/7wIN9kZ+Rqcl1wUyDgsNdi+1n4p4rBxG66QmYpE5ESuAPcP0QAzIaq+bgBfxC+Fhy11Hj/
	NB8FqZGjwJksRMDlpBumCcgVT/5MpTHwSq2+uuKQH6qoGDSQmbClYIVOx/7osBVuZPlniaj/3hS
	gJ82Eo8JOSsQcONi6sLrDr1CiO3zzOaSWXDJcAyR9rPfPi0y3vJsMZCihz7AaW1CRGUBu+g9MmR
	spMCTWUXXx9BGKi7sNRyqBXqtIFnMVjO3UTJRvGP8jaGJ5WEHNtVaepDC78wGp6psl9wx68Tqtm
	Hf6hzLw==
X-Received: by 2002:a05:6214:4013:b0:91e:ac55:fe72 with SMTP id 6a1803df08f44-923fc164bc9mr31975836d6.36.1797103582206;
        Sat, 12 Dec 2026 11:26:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm50920126d6.38.2026.12.12.11.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:26:21 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sat, 12 Dec 2026 22:26:20 +0300
Message-ID: <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Park Tae-sun <ts930@dgu.ac.kr>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when userfaultfd is unavailable
In-Reply-To: <20261102100211.141831-6-sarthak.sharma@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
	<20261102100211.141831-6-sarthak.sharma@arm.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Sarthak,

I applied the 12-patch series on 4ec72f133408 (mainline, after
v7.4-rc6) and tested mremap_test on a kernel with
CONFIG_USERFAULTFD=n, in a 4 GiB guest:

  mainline:            not ok 26 mremap move multiple invalid vmas
  with the series:     ok 26 # SKIP mremap move multiple invalid vmas - missing uffd

That is the only behavior change I observed.

I see 05/12 already carries David's Acked-by, so the only thing this
adds is the before/after on a kernel without userfaultfd.

Thanks,
Nikolai Dokutovich
