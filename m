Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327930;
	b=kI0pNbUDUfQwAx0nghR/8imHDfhJ80zYv4/L60rlKcbGH7BwkDK1GyrI2+gz3bxvnMap
	 nCwizl53gZkwrAh+MFaO5cUhAcpLtV8MYEnxY4DiwUNcqdgK+Gh2r10tQhMsEtm60sFsD
	 pDVOhHgK5zL8Eglx/9VcYOiT9w1hjZWLwproJCoBplcGVlGNOLtKNFH2sQ4rt1SWd2BXU
	 0KvDfOyAAfsWVeUSec56Z6viGdKH7WIB4EPlDL5vegjpbe67PQoFK6UrKheydLGdP5FHF
	 WNVDWbGZzpYF1aeNbe51z0zqY6Cw7KSJsaJ4gW56zhB1iC3TR5DhAdy+2uemfanrMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
	b=lswrwCQ9IHMZWolHF7VEYVXHpNsdkOCQb8qibPNFm8EOI5mo9G1eo0YfkineKGyWE/TZ
	 m4EppkE3IybVjGMeDjJo4bw+AG94Ds1hnuxY0/HNtCihOocMlnXCr+4RBhSu87sGeqCMj
	 TLXO5aW2HRUmeSXPMUFei2D+A0NZrF6gPqRYE5n6xNd/fHMUnlf4VOwU/ntT4yhx4PT09
	 9E1t9nfnf7uwJb0jvuMZMzDQ5UAjT+c0zQHs3pdMy/Pwqv4CsiaTwqg6CXBCBHK6bwVXC
	 Y/g2vmSpf1GXh+vrVMzqPNmqatWSZoXbOyB9M5CO3e4VnfxxN/bSEnHA3qqsHnHLi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRIcGby2;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19E6606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 19:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRIcGby2
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso442340c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 11:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327929; x=1796932729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
        b=yRIcGby2IzqK6k3H8nNUojlEAkaZRxOAFGOFtXMCKn/pYql0H3D8t8aknlq6tp7ROR
         fmkabgqM7jTO+Imx1dm0kjQye+E0o6oR18o38rSWfkuXQP9Qp8RnLUEfGo6UMCAwAPWH
         KfYZTV7YYA5CSHpTxvgQl9dU5znrQ7RHlD3521V1Fnr0pXOesgwazgjv26dBsEXVYkgJ
         lMI5M0TkHzljPm6uNAmQlAVS8uYnX8TjuEbFzVdg7/VedXKyOMh/k5Gp8W9NkHAW7Rox
         wG7rXnD+/eaDbsPAU5f+IsuRRA1yoLuB/GT+TBrjFWvlmo6MyZinLKzQYZpextl00+Mk
         YMAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327929; x=1796932729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=17W9zvL2rElJZvH7PZhoQRH7weyfHCbwHLdv06bncLU=;
        b=W2RtUBd8QwkKclQm/5+KedsL4D8hjdbKoqSz0W715ks1Zz6YFO4iwxRaH/IdHC+4Xi
         EG5Sy0H8RiGYZ4BDgRhC5UWz003y/6vaEo/2CVecxse/LYoi186Eslr0mXoHvsZTpqai
         bX/gyou9gyB+AT70CpBn1lKUTHkNslgC+Cyye/jyLJVzYJMH1HXq1612/grnfdnWoFYP
         XFL5afA5UPSd8aS0fkt8C+mJqc3mLZy/9Y5ehqsbeDytYgXmHdaPWUxxOh0QfBrEZ94l
         +yz5FCqm7I7gIHCRQlQOIJixQkxLLAApE+yvlSC1sX35VEcxhHEo8eL63smJBA3Fw01x
         k7SQ==
X-Forwarded-Encrypted: i=1; AL+hErGtrfl2G8gkGPZir0hkytd/quSVPuEurlRtYL4XWn+6EaS+fSC+gQnO8BfTpBq7x3zPPehDvXM76tAXdr8Jb3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BcKJFf4Fwp2hoxogDIuXXN97n/bGaDx4QYOP4nMCVnAYzhv6m
	FAyJzB6zx4SCJaCXIy7WiDEYuutOCkr+qsVZ9kXkJziKOATFTCs93PL2
X-Gm-Gg: AZFdTZdeGrcJWm8jFN86A23qwz7baj1ZpQPRvu2tTLdyROaPRqYnlEHgNz653EPmHGF
	PPXO8ylY8Ipieo3dLtkKufntcGBaHgIJPj5iJOBBuAaWLN9R/drbszk9+3gf8Rs3Bchi6T0tkNZ
	WEqpLQVEEJ6s0q6L/E62ZWgvuDWuhG2XaHwdJq/mmPUVNKc+0wtVar0+GqZf7wyc0dZ2/M67D2Z
	o3pleB6j78N3FA/4YARNoQlg78q4FlhZgGHRxQ9x2ISIz8qhXAREEJ+UFFG5NnOapA0gvDfjE4e
	9qSCWPeIa5qmz7ZNxC8K4PeOabpOv4DyU8HwL8IDnmQ/fwf0n/6Ahic8g7jXH7KKe+uSbTIOuzn
	2PbB/Q0l/ryQoyJH7Ik5/fq73tUMAwCZIujIbC0lzs92V9ukdanGJFCBQW5FqVGriaiS5IbQ5R6
	FnFq6EW2sgeCJZZXw/AT8SHIfVk9bigSv1fCknVygHG3WzlK/jQIPYbi2QmGu0Fn8gcx0/gNOa/
	+D4FLnbPCfwfNdP6ydWg3VTXQ2oJI0RGrQDhCl2E2PCvHDPMetMv8jdVEI+8KbChmXnsX/WLg3W
	CihamPprK4Rjv4osTEd0CUcB+1c1kp5bTr+Zn/aDUq+rfkQ738/FkLGnhFy0b8yRHw==
X-Received: by 2002:a05:701b:465f:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5568cfbcdmr44381880c88.16.1796327928482;
        Thu, 03 Dec 2026 11:58:48 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:48 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] cgroup/cpuset: Fix partition switch after a sibling releases CPUs
Date: Thu,  3 Dec 2026 19:58:41 +0000
Message-ID: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit 2a3602030d80 ("cgroup/cpuset: Don't invalidate sibling
partitions on cpuset.cpus conflict"), a partition without
cpuset.cpus.exclusive whose cpuset.cpus overlap the exclusive CPUs of a
sibling gets only the other CPUs. When the sibling releases them, the
partition keeps its CPUs until they are recomputed. A switch between
root and isolated recomputes them and takes the released CPUs without
taking them from the parent, so the CPUs end up in two partitions.
Patch 1 fixes the switch for local and remote partitions. Patch 2 adds
tests.

CPU hotplug recomputes them the same way, so offlining a CPU after the
sibling released its CPUs also leads to overlapping partitions. Chen
Ridong's v6 "cpuset: rework local partition logic" and Waiman Long's v4
"More fix patches" both change that path, so I left it alone. The switch
problem reproduces with either series applied. Another way to fix both
would be to update valid sibling partitions when a cpuset releases
exclusive CPUs. I can do that instead, or rebase on the rework, if you
prefer.

The series is based on cgroup/for-7.4-fixes and also applies to
cgroup/for-next.

Testing:
- Reproduced on v7.0, v7.4-rc5 and next-20261202, not on v6.18 or on
  the parent of 2a3602030d80.
- With the series, test_cpuset_prs.sh passes on cgroup/for-7.4-fixes
  and next-20261202 with 8 CPUs, and on next-20261202 with 12 CPUs and
  isolcpus=10-11. Without patch 1, the new cases fail.

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  cgroup/cpuset: Update the parent when a partition switch adds CPUs
  selftests/cgroup: Test partition switches after a sibling releases
    CPUs

 kernel/cgroup/cpuset.c                        | 41 ++++++++++++++-----
 .../selftests/cgroup/test_cpuset_prs.sh       | 14 +++++++
 2 files changed, 45 insertions(+), 10 deletions(-)


base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.53.0

