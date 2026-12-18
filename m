Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564523;
	b=oXg0sBHCTJ3ZXn6E0mrmaxcDv7g31FnuilJW/eArqip9qiAMoiymbUZZXm2eBfgGX7yM
	 46r4WPFDbuPOSeQ54mXH8fDY5mPuA604yB7CR8/+qYP+c3N+7qDts6+HrBSG07oUHPHiQ
	 ovpIzQFUUkGuG6D3sXG4BC293DD1JeBfZAWtoh2ihtsfJqrXATo0i4fHRotDq581Md+rG
	 0EeyKwuvjdDw8CMU5r3pLruTwzjMbK3gop+Plo2dZOOeuCBD0PybvtPKlASpRy8pVBdB0
	 rYTIKw6HvkG6N4MsKY/KZU3J4yeM+SbjfRnOX8OCq9qLU16qKbrySFwx1ru4ETUWp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gi9iANhV3OLklfOCzuH4XRFZnIVBUmw4+uvABxb55V4=;
	b=WWgJF8XPTJnM9zTmw09vnpgs/iPERXbzHAC8os6578jI2x8oOTNLey099pLO/WjnX4G4
	 zZbHcpZlILEx7Fc7UO3mAqDa4Icsb6FSSdCmi8dOrbm8dpx38L0rKMYTEXlyISawqM+VZ
	 lwOZLL1Kel1jSuc8JGWziGdJ19QALYNkNCuP+7TG5qkdNNJZTQJtNaVwByklTZ2Cla7/x
	 OSrQ1DaVdNJYkEvqjwTfl6y0Z9XDyYp0gF/C6zLdDDAofxSnIX6IExjC4mupsSqe5zAnh
	 Ar7j87VdUpWDlxCtrxzstp8mt9WaeQ+Y2hC+RNh5oixpJL19F+gp01cZXqGZwgTjMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGuGvey4;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6C4606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGuGvey4
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1759650c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564521; x=1798169321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi9iANhV3OLklfOCzuH4XRFZnIVBUmw4+uvABxb55V4=;
        b=JGuGvey4mDog3RuKChYbxoyJPMpTciNJ/hqBQaFeqYI3fRYmCVNlzyPDMni/rCw2Dz
         3MvJsbnNes9lQ/yT46xOU3wLDNv4WHgEgTUxpGs01UqiN1Pv0uggTuZHcvvqd/fo8QHA
         r/8Ap9ivOzRmzKiJWivj3F4StCxCaJQNIV2XyZRuyKCWht7YmVxFF+IVqaoEm2j5S5Ii
         I3NKpw2BeNEGSAw3lIETVKZlOcfujpwU8kl12sjQl231AF7d1pzqdehJHstYvCrm8DDC
         xn1bU6D/kvdauLcugOuFaS5k1eao/Pwo/Um76tZjsiWBln/z0gyw6zzAlW89iWkY20KU
         bdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564521; x=1798169321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi9iANhV3OLklfOCzuH4XRFZnIVBUmw4+uvABxb55V4=;
        b=svCH14luhBzQDqoqa3k/984lzfRZmHgWk6feN2ay/Oz5aaXYBf6SW3Ec790VP0QxQ6
         rvIbkZj30l6Pf7eir51RV6AJoxR+Xu57nvIhV92IiGtznZQ+oXRXZ47aRo6spLGaBmc5
         4YTdXtRYEjbu0mNb5Ap5MNqkrtF6DMWSoYwt6kSVALWEqE9qAzPYjQmUWPXW+OD6hMoG
         0QGLYYu7PUYrORwcChdMvbdO5Q280rh3b9gqqY6OPDbGWn1/7o/yBXlfAIrxT60ykE2L
         hULAQhbR9FykCGT5Tqi4aTXuHxmKPeVx6ZuEV0VusthIeF1Hh7TJkJib6ynubFP0OTCu
         DNGA==
X-Forwarded-Encrypted: i=1; AL+hErFu0kwtWocsr8oG10zzeBkZmcoYlpGCf9OKP8bQXty5ytdzQrwy+xTDecZ1RNn006z2RNbYKEaqy9BII+LSS2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHqQtuD/P/YUPPC2yfYfA5UH5lgHss25zRG453EESBaCXdZNvv
	m9S3hXVWydg154QboJ4zl+7ikhzh6VVhU7Gkkwv1eWNAtpiZqzLZh/+a
X-Gm-Gg: AZFdTZcbZdNkK9nD9kjf21P6JNumVtpJioDbMnlInzQt5flMObfl8jyXySFAcAZnIzJ
	D4eqZrEwA+1QX4u5y0eRtYKjoVUCBA9KK27nGiIMOy0ccJDzwBxSFsXkkbOA5XC2ym9IQNNir0/
	qniLhqr0zJGt3a35GN9mv79i9tWCPBMsLG5P+kpOMBbdo/CXbOSQxYpEPdAspcLd/eP1Ni2vOmR
	tJXCQ4Hh26SNtdSfQw9iimMoWtRnQz8hWtTBHZpfMcFIWDt1ImbWMpYFpaFkfHL2/0lUM06WS1H
	x5PFc+TfvnSdqkWYICcAs+uWF+bdMtIYRe0V0FydBBuMEf4r19Fxo+23ZcxDkCEIsqNcQBzgfaw
	32TF/MdzyqKfwYsktDM8DEfux6NCEZG3uQPIBRnQfm0Dqq4cFURWftYfX4T/u9G64FUHYueq1qr
	uWwR9ZDxxt45nJE+c52N7Oy4BEB9bWBo2TlCVMr5WLDvrtQ5jjdOHVWZq/ug2UkmdtPWZ/WcE6j
	sWTvW26VQJLx2EYMgO40YajJQVd5OQF00AjBQx028YcjrxHW54rGJtORe0/IqhEpc5AYIpNJ4qR
	rT+k2CVkOthCkjouNaRVZPku9Kab15oGTzhOHXThwtzQZNJRrPT0PADJKetxcbXpWXPyj4ybtP5
	YHhWa3+6rAJnlZnRnnI1TLeylLSl7D5HBEZ9Liz4t9A==
X-Received: by 2002:a05:701a:6950:20b0:18c:e014:6f1d with SMTP id a92af1059eb24-1bc05ab9044mr3922065c88.1.1797564521235;
        Thu, 17 Dec 2026 19:28:41 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm3321203c88.2.2026.12.17.19.28.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:28:40 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v8 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Fri, 18 Dec 2026 11:28:30 +0800
Message-ID: <20261218032832.26394-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When a learning VXLAN device snoops a known MAC from another VTEP, it
rewrites the remote's IP address in place but keeps the remote's
dst_cache and remote_ifindex. Traffic to the moved MAC can then use the
route cached for the previous remote and be blackholed. Patch 1 updates
the remote the way vxlan_fdb_replace() does, under vxlan->hash_lock,
and compares remote_ifindex in the early return only for link-local
sources, so a "via" device set on a dynamic entry is kept. Patch 2 adds
a selftest.

Results on net with 1, 2 and 4 CPUs, per selftest case (move behind a
router, move to link-local, via kept):
- without patch 1: 0/7, 0/7, 7/7
- with this version: 14/14, 14/14, 14/14
- with this version and CONFIG_PROVE_LOCKING: 7/7 for each case, no
  lockdep splats

v8:
- print the migration message after dropping vxlan->hash_lock, as the
  code before this series did (Sashiko)
- selftest: read the allowed CPU from /proc/self/status instead of
  parsing taskset output, and skip the cached-route case if it is not a
  number (Sashiko)

v7 RESEND: https://lore.kernel.org/netdev/20261213152746.1354-1-ilskdw@gmail.com/
v7: https://lore.kernel.org/netdev/20261126182329.91058-1-ilskdw@gmail.com/
- share all checks between the lockless path and the locked recheck in
  one helper, which also makes their order the same, and drop the
  redundant lockdep assertion (Paolo Abeni)

v6: https://lore.kernel.org/netdev/20261119095256.42005-1-ilskdw@gmail.com/
- update the remote under vxlan->hash_lock and check the entry again
  once the lock is held, so concurrent snoops cannot mix remote_ip and
  remote_ifindex (Sashiko)
- selftest: pin pings to an allowed CPU instead of CPU 0, skip when
  setup_ns fails, and drop the CPU pinning from the IPv6 case, which
  does not test the route cache (Sashiko)

v5: https://lore.kernel.org/netdev/20261115040609.61134-1-ilskdw@gmail.com/
- compare remote_ifindex in the early return only for link-local
  sources, so traffic from the same remote no longer resets a "via"
  device to 0 (Sashiko)
- selftest: add a case for the above and keep lines within 80 columns

v4: https://lore.kernel.org/netdev/20261113155133.75090-1-ilskdw@gmail.com/
- add the selftest (Nicolas Dichtel)

v3: https://lore.kernel.org/netdev/20261111180001.2475-1-ilskdw@gmail.com/
- use my real name in From: and Signed-off-by:

v2: https://lore.kernel.org/netdev/20261110153020.9635-1-ilskdw@gmail.com/
- also update remote_ifindex and clear offloaded, as vxlan_fdb_replace() does
- add the IPv6 link-local case to the changelog and a second Fixes tag

v1: https://lore.kernel.org/netdev/20261106144406.66035-1-ilskdw@gmail.com/

Zhefu Peng (2):
  vxlan: reset the remote's dst cache when snooping moves a MAC
  selftests: net: add a test for vxlan snooping moving a MAC

 drivers/net/vxlan/vxlan_core.c                |  86 +++++--
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 228 ++++++++++++++++++
 3 files changed, 298 insertions(+), 17 deletions(-)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

-- 
2.54.0

