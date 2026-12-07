Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670308;
	b=nbsfTrnq0/vkwu7CDGCR9LEyx+vuRA+MhOcmdu5EjvJbnTZlY8lR07jzwP1ESyhZGIKr
	 LMD+z8GZ0XQ4ZXB5Zi1nFgzwGcjRNY+ObYJqQAANMFMpzX20PYLbQjmSRv+AFld90boN4
	 t4s5uPePV+RuXr0kl4gF9oqwQmqxEVAbUOYXqZZxstamyU+jrdimyFxIw1t5ZEiZLeZes
	 Z9cfRwiVCkmJAmUSySuezUBMpMHtreb4G3vRSsX8UJXilUGTc4uSGrIuaAs+BXJHonadw
	 FvgdK53iZ7BPs3KqKCEOzRLYeClPE/HLZwuGcDwbGbVvEQJ2Lm+57exY1ndhDbkJcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
	b=UGedg/iqIF4JWEe0srjzTbgwRpmonsmBASGoussGLJZeaUka5FxpnilDh/cZUZbeSfxa
	 tznTNnEWUugxXE/5d7au7o5kjtG1WA9jaUB5fmZfSL5/GDBmSsMnR4rdA+8R0wnPKFa2L
	 h2haHmhO7RD803X+AQgv2gN1UWUCpSp6dMn87AMPVMZbbTkdrbHoEYDV5K1A/pZI01iCn
	 kp3Wdr3mUmDYbkZFlIlZ8WCfrUI1BF86kvtemwKtbeRT1NPXkAFJsyF9i5Qu+X5tPE7d5
	 1jPOCOCtBuVyqpz/FQWs2mG2fLcLS5beLot8m4tfzyr/Nqg58bbjlqTbV4N1EOxa+HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC83606A33B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC83606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b3559d2968so28247b3.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670307; x=1797275107; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=VvWd0inMcvgMY/q9v4dvj33bwMWYAm5tQFGeIA2hWOh9PZTtl26plWu3LcKfR52ecp
         mWTnCtBkyGCm+V9DkEzFn0IvZtXXogzv4pMrXC2/bjtoqw21C7wDR5zW2Qw43oco/Kh9
         ywnOvc9Crd3avsw1nQmJL1C0wDYyg33AFw1hY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670307; x=1797275107;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=UPWt8VQym+yiMh5Ep7mrxMRc3cK8NKLHRosFrqqWZQxGArmpGbirOLoto9rsHeW3Ur
         gaIn2pH23ZJJ52PYiNjLr1RG0QynfpzDlMEq+jIuk9CoW3RoTLUTJ3JIrr4/C1yOooDR
         nBB5X6LZqzgqHPAZd5PVOAMNPC52kzTcIBgYBOK+EdtuUle7wNhfXXkEExf0BO3lJls6
         xisAYnPWo8/+tDfIRA2ejMIDiz33/cbex2TDyQWBmVF375ui7sq5tDGAuj4Tc+XkziMK
         BRdRrpKflYZWaosU0tBSLpfR5NkA6KvyFnJJ/3Lv7c4sBUOkDQ0sYhJET/ej49VpATDA
         0NIg==
X-Forwarded-Encrypted: i=1; AL+hErFkAAFMS3dfGne5oHLXwm7lSAC3yxPe+sa3B6s+CtDLJBIGp+AYywMDh1zQjsGpwTVxxVnReCfQ8L5k6f16Q5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIY1xG/iVVr3KHeS1ulrYS1XZJwocumuAXcmbTjUV0H9ieu7Xd
	/g9sJupZHiL5v8Wbbyb0J2Px4K7E8JZLopgiprVZN8SpQDuGBV6b+S3bAOzE8my8lVM=
X-Gm-Gg: AZFdTZcRRt2ErZNDI1PIaA6fD6KBR6rRn1+5294LCGyoGDftAYrQcpJIiwehJj6/oyM
	DwFpQ2yJdwP1fOG1s4NriKGghFwaURQOsVyJNn7BC8swAhU+6aoSJoW2QmABxjX54Oh48l/SuO6
	Yp93omdmkjl0Gvf5FJ49ThuxtEdVZH2s57Mvw/jXU7SKU4hJYe8C+Vf8IISzjopxcBOx5QX1/YT
	OZzzEOOWSlmaaDagOSWugnZTVfSSTXV146qgwaXMJ+EXJz5uraVpa5694ATnz8tkwNDJ4y+9kXq
	pT+yad1rBpZh2F1cUbz8Bj8wISlcEoT1YFka9moV+tN7hbOqqfcF68AlarkgiQg5XoqTKBSYd14
	7deTm0oA6b4dO/qeaH3S5eRBKy1dHcscEpJNW+a22TBneJQaVO3lKFKeGabxXA5MSAdY6e8RNAr
	0fRa77I4i8JzwWAUN7xemap3tVUZ/mitQTX4p0StK/mjwZ1y47B1o/UHdQkEGb4lN2rtJ4Z+ppY
	NvkeHq3fzdqQTCXp5kP5Ae09PlVKLtEZoTr4IGEF2dnpr9+iM67ac7nohA3TlZlm2ip6jKTGOK6
	mj79QYs/AtNM1HZmH9byozVW6VfORSyyo8IK9euxtO78y9guArIiIF25TQN69FtruD4grsambCE
	/VcDZN3a1GzmRGy/iNB0/FJ6GSxl1xk0qNBmoYeYv+EPqAVh4I6McxoH7XW3DyPSPHqOgxHbLjb
	/v5mMP6Sf0u+G5fWQj1402R2pAbmYXLrnPo6DjvKlelVZak5nLlOMs43F9CJZtdR/FnO7aRmr8i
	+CjuKAh/OrIlaQSji9RLb+otH0TkBwNu0VNJrkQBF7M
X-Received: by 2002:a05:690c:a95:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b660df1232mr55095847b3.55.1796670307027;
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm4773433d50.18.2026.12.07.11.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:06 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:04 -0800
Message-ID: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. It still
applies on top of this one with git am -3 and the two build together,
but I haven't measured them together.

[0]: https://lore.kernel.org/r/20261113220539.2275715-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 134 +++++++++++----------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 100 insertions(+), 78 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.56.1

