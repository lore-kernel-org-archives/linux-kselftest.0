Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470601;
	b=xP0UhTQ0us1Ksrz75tJl15BTL2CVH78MmXuyI1DS7pOqSckJjOow59QMlrzfOqNT7i12
	 NWJqRODHOq4WfiEIhxc+StHUDAF0CWmqChHlow8qLDj/+wlpa1oMppAZIWuwSXvq0pt5P
	 gNFMyfRPUSecoOOEJKRzTo9fxNEayabMqleYLR3jj8b79q31fWl7f+YJEnOj4/G4nAAyx
	 eq1GBVEPpKHSj6m8JlI6rnOuXdFMWN9Gmz1JE07hz6vS71An4ddcAzD/QFhuWxqZt8zor
	 CKrvyeONlq+c52pEdv4mCCMMBB2ekcMP6LCO7IZvAU6iiw7d32upR8G113ZRf79Wn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
	b=iWF8s/e9+ewKHGCd7Zs+kgL/lOYihtMBJEelizQ85icB+yjE7NRPwwcOArCrq8MDzovX
	 TInoHVdd3ziYusS7yNJLNyUGo5v/XCdygIcUvjfloPHmS2+Snk/fT30Q4BgxEOzwK/N1E
	 55VU1nUjDJHXVAoHumyAatr1Lk92mOgMSBJ3QgKPkFWpR1ZFgEQMhIBZ5XEB+gks8TouO
	 hbkAjyiGloydj2zGsw3y641t+UVIb4KS8VPnjE8RhfM4fGKD/18QeTej+58sB/qcDs6Yc
	 p8UjxsEfvBzruplfEc49I91zqdpOe9bnlDAoar++X8cP+fdLZVGwoyotiVjnU27ABzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vz+rv4n4;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB05606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vz+rv4n4
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57fc242db57so168929b6e.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470600; x=1798075400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=Vz+rv4n4NoIm0frigc7jSSwhsJzFRHQgqQVVP1RgkZQu1PCP9Bm/jxUQLY3JYYjzLq
         +GvjHiBcOZKf9UmTLfawtFnrkC2I7afscXqhAustHL1YU0llTAX7XimrjfPqr9W8aYEV
         vC6fYTiJoC0wDrGp1yc2CKEGnfBUvTl2Mo+aZ3Bhef+iNb7Uq6VXeoUXLJQNbd9QC8OD
         TcY7ZID7ejtsltFprOf0Pt0GPh71foWDVk8DpT48qESuvP6UuT+h1agU/ZE+PqF8xu+g
         6GOYXANZ7Enl+FWtk+CZNHuIwWSWvSeydwm0MnxNlIsJOKMmXSQ9wPyiAtd8HRtbRF+g
         6Zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470600; x=1798075400;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=LqRtMe9FzG/utbRukB1nSu1hVoE7Jim9asBGE1gzIFBczX7USIn1gy6tZXkjxxP1x+
         zICX6DZi+9X9S0Lay+LJQPE4AvSQeDzfJBGej5ROO5y/pkjbIHFpQOwverMWrE2aJppm
         mb+fDwjOWpoqckTBS9sn6LCDqLVEhJwdZYei3ClhDqqjSBq6/WXlIRCjg5ZGxrQksCiV
         FtwKLKNOXso5+wMKAOpjZ+aOq4bzSbluCEKPNoWWfEW0EaUGiZIIdULNGugC8XW9ZRCC
         wxi2bhLNXXCArL7rb/Z6XNSd6cdGEw0mX46IX9aSCpi4Gk0jQJoxuq54hF3pJwWYb/r4
         Ol/Q==
X-Forwarded-Encrypted: i=1; AL+hErHn13HqGWLfCJNuVuMMttANf1lkWK7JnSpx+2STGkIpvZ0zTIojC5F7GzVbUHl2JMS2oWa8VJf62hYkQyANZMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZraOFn6frT4S7OFFn5c4ZvWSF6fqGVQXwHO078kM0YKAq/x93
	RqpRw27Sd1mk23zXyje6sCkJSdSqBY/XH6Gs+atNDsY889As5u6biyhJLuUyZQnlDfkCPrGBn5X
	CUqSqlQ==
X-Received: from iobl3.prod.google.com ([2002:a05:6602:28c3:b0:9ea:223a:6eb3])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:318b:b0:57d:108f:2461
 with SMTP id 5614622812f47-58272db3fffmr158058b6e.30.1797470599515; Wed, 16
 Dec 2026 17:23:19 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:03 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-1-avagin@google.com>
Subject: [PATCH v3 0/3] selftests/mm: a few minor fixes in soft-dirty and
 mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in the mm selftests:

- __get_smap_entry() only matches VMAs that start at the given address,
  so softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Changes in v3:
- In __get_smap_entry(), skip continuation chunks of lines longer than
  the buffer and also match the permissions field in VMA headers so
  split long file paths cannot be misparsed as a new VMA header
  (reported by Sashiko).

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

v2: https://lore.kernel.org/all/20261214233158.1683994-1-avagin@google.com/
v1: https://lore.kernel.org/all/20261208234322.886919-1-avagin@google.com/

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: find the VMA containing an address in __get_smap_entry()
  selftests/mm: include linux/mman.h in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c    |  7 +++
 .../testing/selftests/mm/map_fixed_noreplace.c        |  1 +
 tools/testing/selftests/mm/mremap_test.c      |  1 +
 tools/testing/selftests/mm/vm_util.c          | 53 ++++++++++++-------
 4 files changed, 43 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog
