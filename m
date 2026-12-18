Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622218;
	b=Hqrk2SwKFQbARRcFw5Jw4Yn9qdtsdDpRi39Jmo2Qb4BVrJgxRnj+taWaMQj+9y2yNgp0
	 s88CtOVV0INoq2d6IvA/0H1cg3EjkW9axDkbqmkhe3rb6q2HEwjK8aO1MyYDit8SVpFD2
	 yJU2RdEYehXo6QqE8Wqgj4oF+/+z53kD9md/lezq+nZSFNL11mY7gfnzOWAljjEu9J0Tw
	 GRjJQoHaQiOisJNz+jRw0jN45AjZ8GoGL2iZsNB8ZsfeeoGsrPABLJKJDBsRLw1QfO1kx
	 j+si/Ilr05jnjYQvM3RJnT1mQU9nZ8EdpLH2NcCDbrXgh56U4yzRFvx8z5YZNgr2WrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
	b=tv3ChP6c7yQUwaltwV5VvaNluHPVjrsljFTsdlUShFGkPssuPUWj5usRG/qRZ6wjNrnh
	 +auAknsVZRErjkjgss7ujyRygAK1FvOLVoWeh2tVUth4VR7IBwdF+wpIxclX25oV/sPJd
	 olKWsO0wqCZdAeNu3RHwMPUVguf+Lsj7y62rYEKGHHFyYF6utDXLXBIaLpjTyo7kd+B/t
	 tSAP0Z3U5u340vdeVWJ3/5c3/Mv4vZJ/JUb/dkhjj7jH3/IYbuW9cuKPzrwavjhFbk1Qr
	 KXfN1YTmykHiY8wK9sCCLt04ZOybxYWa4VSpoIqoHQrTHgZkkFmCq77VCUSIrCpmalw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQnjLXgk;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E97606A6AD
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E97606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQnjLXgk
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1573106a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622217; x=1798227017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=nQnjLXgkb2oq1ULlGUylgkQQIybgBT2Oa9GLTZ0XahWCMdDVi+37kz0aYaLJcmciBd
         Lvkt6ieviSdoUbcrxAsnAs+XjxvkzLxMMKX2lQoHhBK7Aw/M3rJPuJnV+z/NOz8ZCpol
         ob/c9+iPWpzeibEtLhpbUPp9qlsn0W3w1rxI+xc5qEJvQL92HutnMaFpzKEX4hZWAp13
         aem920sJot0sSiluELJ5hEo+h3BsYlswuBg27FC1hZ6OuUZalwqLQsLmtXso/bmwFLOY
         ULxtggE8eSdjP3lXADGwKmvGzyGkwqktemvvS3acijsbGO/heUsbzReccBm+TrU/bFb2
         mT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622218; x=1798227018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=mfL4a/KDwk9lix6Dv3PWVLdJ8OqC3Md6PmokV9K+m8lizvA1VlCH5OvpK4li5mxGjj
         cjqHQKvxmJjnxEDyrOr7nrQ+AQuCZhHPRYqhPSx0NRdqLLH01uNMlLYPvFdhJK9Do0dS
         puDk8PGeoGo0GuD+yXLIEHaompywfiVfYd2pvBrxflfy4OIE87rSm2YNtVP/sNNokJRa
         95QA9RQYidY07ApvTTI4ItdnRwWY77KdTZ0lD/yb2lHjl4b0yK8ZOijG2fIhdd30etyb
         TQiX9yCIG3BJrobMtQuehdsbjNkN3JcNZwEQsOprgqhAjFqjEU68+VQemOQ2r7SV/eq3
         fA0A==
X-Forwarded-Encrypted: i=1; AL+hErE0AhIlTLNb/N8lmdi9hQT84V19ZuJM3s14y3G+cySDR97G4bfWk489MnFz2bltIyLd5ctBXIPziJUs0w/P5TA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdL4b49Kc1VwfSFr9AHRmUyUvawjBM6srpYzGeyzuLXmLEk6UN
	K0mG4Hh18Xk+cpu8sjSB0R1mi/zVEN1p0Ykek+AULGYmhlBYG+/e+Dmj
X-Gm-Gg: AZFdTZdxvKm8yhPRgultFZMuDiDetWAkFJfwTaSO8iz+cBeMbXHE87vBevVdKB3uusN
	OR6xUhFRa1vmsJqNG46OdXplqmbHslgi/9RRgFkGyH6IeeC4fleI1MQu4l0FFzFlwqhN078+KUj
	/Lf1ghCiHkXmXzN84ZC6nK++zCSK2uz61/c6NBNw9xUre/1Bh1g21ndVdSQ+Cy0RX2ac/ogYtPt
	1Bua9JICME7z9qyQd/KI6hVlVYMqQ80RlV0otRxGejdnn84xEx7e5yCAi0tMgUpwbm3EldP7MUa
	B/j2W8uLIbIwR3joefmd6ZLYqAH8puv4ZkkUZoH4l7A8mTXrTJs6gEREkjWLuRgKFjoF20hL4kA
	8VLW7xjloexepEp59FVGPPGLN7DUVgdbcxGFtZsZvLT33OInFWoXzlrqlRWiBa7CTLwuRPgYnpl
	CYi7Si4eLSEcSKo/+kU8w5ixpYo+CbP4h7XDKJuCiyWk5jz+WvIUtlHyIuG83ps/sW8U9E/jjTX
	iqG1gGRhMLp/fWtFxiPMwSz1SNegpg3GYZx3CaHlqlFyRrhuF5JqZXvTxHaY16EoPXQvHtHswgE
	OeI6A+d8M+3SA3sJo0yUXotvhubXFsu7wLZysZ5tDk0qadmsZcw=
X-Received: by 2002:a17:90a:e18e:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b9702dec00mr5055372a91.60.1797622217506;
        Fri, 18 Dec 2026 11:30:17 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm11378766b3a.11.2026.12.18.11.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:30:16 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Sayali Patil <sayalip@linux.ibm.com>,
	Zi Yan <ziy@nvidia.com>,
	Song Hu <husong@kylinos.cn>,
	Li Wang <li.wang@linux.dev>,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 19 Dec 2026 03:30:10 +0800
Message-ID: <20261218193010.1244446-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
References: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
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

Hi Andrew,

On Sat, Dec 05, 2026 at 12:33:59AM -0800, Andrew Morton wrote:
> I'll grab these 4 on the grounds that they take the situation from
> "utterly awful" to merely "really bad", but tokenbot tells me that all
> this functionality (plus the functionality which the script fails to
> check) can be tested in about 1 second.

I'd like to take on rewriting charge_reserved_hugetlb.sh in C.

To keep review small and avoid mixing a rewrite with new assertions, I'm
planning to split the work into two parts:

1. A C replacement for the existing scenarios, removing
   charge_reserved_hugetlb.sh and write_hugetlb_memory.sh. No sleeps or
   polling: counters are checked right after each syscall, and SIGBUS is
   observed via waitpid(). It covers cgroup v1 and v2 and each huge page
   size with enough pages (growing the pool when needed, via
   tools/lib/mm/hugepage_settings.h). v1 is skipped when the hugetlb
   controller is in use on v2 and cannot be mounted.
   write_to_hugetlbfs.c stays, as hugetlb_reparenting_test.sh still uses
   it.

2. Follow-up patches for documented behaviour the script doesn't check
   (e.g. MAP_HUGETLB|MAP_SHARED|MAP_ANONYMOUS, SHM fault-limit SIGBUS,
   shared memory staying charged to its first user after that task
   exits, hierarchical limits, and the failcnt/events counters).

Two questions first:

- Keep it in tools/testing/selftests/mm/ with a small self-contained
  v1/v2 cgroup helper, or reuse tools/testing/selftests/cgroup/lib/?
- Is it okay to leave hugetlb_reparenting_test.sh alone for now and
  handle it separately later?

Until this lands, the pgrep fixup [1] and Guilherme's /mnt/huge
patch [2] still fix the script as it is.

If there are no objections, I'll go ahead with part 1 and post it once
tested on cgroup v1 and v2 and multiple huge page sizes where
available.

[1] https://lore.kernel.org/all/20261213105029.4146866-1-lylin1023@gmail.com/
[2] https://lore.kernel.org/all/20261208173952.565813-1-bxrrosbusiness@gmail.com/

Thanks,
Kurt
