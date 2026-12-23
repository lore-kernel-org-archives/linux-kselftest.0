Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998839;
	b=LfOXMHJovy/kcRH3ekM0c4HKI41o3xEGPzuPOMUvIRRJP634gdhqR80NTYAQqwwz8XXy
	 ceY54sJiePeQcFVBzxQP2jPxXTFFvKENNSMNh36XjlNEs6FpqsmhFIVrxoQVu+5Jyb84b
	 ZBuy0eSHx9BOH+bi6ual6VVaWZxJudELeTj5USmKp6bpEccumo1NV1r1p1jiLZyq8scIp
	 51h4qG8jkYkpT/T3NzQo54x4BtD9vlOtFYTY3SYQXDVTk63/6wnqn6Pyu37L3eV6+0kF7
	 jV/m/nuYyWb3XtlrDfXrtxbSwSn4UQkyRr9Tdz35WT8GvuT8fvogJECRRpYDykMHczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
	b=Vreo3dfJCRUgOmLp+7Tym88T4vD9rT+stlAuv625vP/5Miw4MKdH/6lvebIv/Mo6V767
	 GF+rFRTV6IZ/mM7DBGjTBlBk61YvW/DV9Qf+46tM1E2eXyjw0XEyWrDUymhcI7+LeNZHH
	 wRs4r6NKvgipMAIilTpmPdkomCKVa7wwFTm3gfQ8vfsjZGsEWyLsjUElgyKaCYbUnNJbG
	 ImZR1iAmJ41ahjJhQ/hepF+DLNU2n0GrzImvl5m2LWhrqtEjGEc+0P1VWmxGRtvKS7W9T
	 Wy93JJqpJmS83a45CIcRKGvnEgEQMGbWGhZTZWJfuuOCTVDQWlTdmBeIuWTix92nQkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vda44qQs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1FA606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vda44qQs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3355911eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998838; x=1798603638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
        b=Vda44qQsg7hoX7EyT+y7EMksoMRWYcDpiGaG2x/YSae1SjvMd5xLr/fIJpw59J2eVZ
         W3MjeRTJ65ennWVLdbltr99DAgZLluhl36BZZ4B/MehqQTKCGKd8mXG5SYj18gUW0oEv
         xdOeqVsBJBbkflsLp34VZPRrUp0ndzVDUR8qARP2mxBILp0Ig7H9i6Giz/xINWjM2d+f
         QHTV/pTErLmgdjcV7YNKq5xsRkvw+wUhsi0YQXs9qFfFUJJtNbGlldyhNJS5r+0+9YXa
         ovSGE2QU3yeCBtbemMElyIJSlAD0EFt6qgyQP0lVDoAtU8N6kFg8u9cYm7gAJgtrwMvW
         /6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998838; x=1798603638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
        b=tUGMm79vWqCwNnlVykucnnIzKvdwVyuBMTp5HWaaqHc8/tAYTfxDlC5EixdHzfrqoC
         DGSIqV7n6VeUytiDGsUVcWoEVWbu5mQbDRkskD2V/xHE3+B1uL4DtXQTxyTidCF8KWCM
         xA375leV2cilrSlhLPn1mshQh548YC34COOFMTjsxnwan2VRXTmaLA1nJ5svBjU/PLqO
         f/Scw8spffsZ7MsIlgSEPssIp/P/SU8vbb4FQs3kpr/x+p0mNVbvrqT2C9aOxxxNGhMF
         v5ubY1z5NEVZAsd3EzQABTrpKWU4HpmAeAm+fs2Unc4V+4qh+GmE7FXlW1U5XE0J/BgH
         8Oyg==
X-Forwarded-Encrypted: i=1; AL+hErEidf0EsHwPGqvDUst08EoEZBIV5wY1jjagQCnR85EuXyRbui8fklLlGPaow5hcp+/3Yn3/3IkIE3tdj/jexco=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0FQ7FUb+c+UfIHFWpkp34kCxGbIf4sV4Z2wC6DVxAZN8Ui/to
	/gjdwSaAatJiNySe53osd6UDmZRI4F/sIIlftSc1zWr2Ubl823x/GGm8
X-Gm-Gg: AZFdTZcYysOylFJTi4Zio7bJcl7JxUO4izcDM594il3DqHynzaTBIxiCYXMNksAB+E4
	RJBvdLyO9EQA5FFCkc0bEqEHAoho6su+ACdmc3p9n7V8fIorZ4wonTZMOsbcf4OodCAYSl4wRgC
	GuHlkPBDPdoyna8WkYRM5jw7wafrvOC8z8klWk/6nlf4BUAo+4uCgBjhNIN5lQ8PgdiprFnrYNq
	LyJCKdbIPGigdpJbHciLL29YL2KEvyldJo9dR7youTb3biNGG2/iTn6mZXSEh5+so/6CDgGrvQ5
	Qxfh7j+MI8VRn1rGqg5wT5PLlnhdqR/yk1V6FvP+ZjihT/8onobdrcXF5X7kmm9QdN6un7Y4WU6
	kqfTJnE5oA5FmeFM+Efe/vbk06d0VdIXL6sGF7ci30CcsJCSPiERiRtXEklD1UO8d7HbW+szwzB
	s3PSdweE8iBR1SzkZQ9H22kMGJ1yHEzx051Q1ddReLoLRv6xRJp+ZrdrPm18l4dBvyImFKaJPL6
	/fQU6KNrlVXyYGDeh2Srw2JlEUaO8AeEe1MgEfVWFE9w5Va+Ig1+GNh0tQIyhHdNcTQipjURn+Y
	h/i8xUAGIPW4o1Veltc5yJQUTBySL+Qol3x8n6kVZHFVhmOYfGjUK8E17uvUxQBJrAWx/CcRvPz
	OvaCmbM3y1eVU6g5rYZ4eUm2/iYzYQ/F0
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr3843175eec.31.1797998837754;
        Tue, 22 Dec 2026 20:07:17 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32661911eec.4.2026.12.22.20.07.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:07:17 -0800 (PST)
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
	linux-kselftest@vger.kernel.org,
	wangliang.w@bytedance.com
Subject: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:06:32 +0800
Message-ID: <20261223040634.68930-1-ilskdw@gmail.com>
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
sources, so a dynamic entry keeps its "via" device and a static one no
longer drops the traffic of its own remote. Patch 2 adds a selftest.

Results on net with 1, 2 and 4 CPUs, per selftest case (move behind a
router, move to link-local, dynamic via, static via):
- without patch 1: 0/6, 0/6, 6/6, 0/6
- with this version: 14/14 for each case
- with this version and CONFIG_PROVE_LOCKING: 6/6 for each case, no
  lockdep splats

I have no hardware that offloads VXLAN, so I tested the rejected move
with a test-only switchdev notifier. The entry keeps the previous remote
and stays offloaded, and it moves with the next packet once the notifier
accepts the new remote.

This conflicts with Wang Liang's "vxlan: reset destination cache on MAC
migration", which adds the same dst_cache_reset() call:
https://lore.kernel.org/netdev/20261217122929.38361-2-wangliang.w@bytedance.com/

v9:
- rebase on net, where vxlan_fdb_notify() has a new portid argument
- put the previous remote back when a switchdev driver rejects the new
  one, as the netlink path does (Sashiko)
- mention in the changelog that a static entry with a "via" device no
  longer drops the traffic of its own remote, and add a selftest case
  for it (Sashiko)
- selftest: skip only the cached-route case when taskset is missing
  (Sashiko)

v8: https://lore.kernel.org/netdev/20261218032832.26394-1-ilskdw@gmail.com/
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

 drivers/net/vxlan/vxlan_core.c                |  96 +++++--
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 244 ++++++++++++++++++
 3 files changed, 324 insertions(+), 17 deletions(-)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

-- 
2.54.0

