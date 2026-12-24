Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103948;
	b=5QOnP+913IErFUIf0ndSW27vJjpFlW/GHXnPZon2JzQ+7IAKQJaWSDXH/19RfP2h6rzu
	 Vr2G5NgdMxYixEdFnVrlyyKxsdbdjpjqiT4coy6SXGVA+arqDAh2QjKFyOfibgu1QqN/C
	 Tbjwddtjw+2yv3TBxEGyJnUfJOS0XwvS3FLP8wqLydnOnHtB4GLvFQrTYpAX0BTR+f3Ok
	 RPi/V+nRQ8IlyO6uldCh4tjNN21eDI9bCCYvFHrM4xP1oaItdZj7NefgBUPvOy9ZY0Jjt
	 qi9SUROEMM70kkmy8P7ne0qQ8/wYvN+dCaijoYrfPUgi/DUG89UjVJzrdczwfga5jfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103948;
	h=DMARC-Filter:DKIM-Signature:To:From:Message-Id:In-Reply-To:Cc:
	 Mime-Version:X-Mailer:References:X-Lms-Return-Path:Subject:
	 Content-Type:Date:X-Original-From:Content-Transfer-Encoding;
	bh=xKEHcD2A3t0g6bj4DflBJ2UC+wxrkHzr8yEfjhBNG7M=;
	b=Mm5NTfp5Q+vARpsK5iX8eyfgJUnhq3svBCNglWaqvbL3uL/j1GnhAKM5oyjjIJIXn6p+
	 N0zmwTRyfxsBFYVbPQCH6FXOmeY/Yt8LZh1FBS+xcAbHjz0Wn4DB4GxpMwJSHSqL4fhj4
	 VfkNRUfV2dg8VOZ59ghMFyHTbciafXgnQSpPP+Ly8Mkv4uNi0f+M+5DaDw+oqrHmwmyh8
	 yDeVzrQJ6x+2QXuz6QXwGu5KoU1BIhBdsEbOIDQs/5jZXad2Ft1RFk3GyGwZmBW7E6vli
	 klEiDsI3RxiEmPOkyDKuPPl2q8UEiDUlMBD7puxB3F/j/xYHALHjSWtBL30Y/QD15vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BxefoQlf;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBB8606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BxefoQlf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798103943; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=xKEHcD2A3t0g6bj4DflBJ2UC+wxrkHzr8yEfjhBNG7M=;
 b=BxefoQlfL+9yTc/Sy1VJSISpfhsAUZ4dyJ/jYIGALxW454TuOyt738n0wXbub7Z3fFKhMr
 zCwC6a9H02yJysZB0JWKqWDSO3SF15NfBEmuVpCmnKmK1Xec/99VEpNTD9x2SSDpfkiX1f
 UNxP3wkkkFdgNmKJ3UnX7f9Z3y4g7NWfHgcuEIzMzxxbqEnoRzKcvJX4fo9DJuP9T0onCs
 Jx+SnZKd4rlYnO1+NI3yIULMNeMhNjPXWf4dWgpwF+k6XFiXlkS8Pv3c/uErBhMvwA1DHa
 AELywoSMJRDM5BR0jlWAyd0/NsZNKM4/ZGOpXSnKd1EmtKHbDHOR/s4D6w+MHw==
To: "Zhefu Peng" <ilskdw@gmail.com>
From: "Wang Liang" <wangliang.w@bytedance.com>
Message-Id: <20261224091848.37556-1-wangliang.w@bytedance.com>
In-Reply-To: <20261223074201.24400-1-ilskdw@gmail.com>
Cc: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>, 
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, 
	<horms@kernel.org>, <kuniyu@google.com>, 
	<mschiffer@universe-factory.net>, <nicolas.dichtel@6wind.com>, 
	<willemb@google.com>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, <idosch@nvidia.com>, 
	"Wang Liang" <wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.50.1
References: <20261223040634.68930-1-ilskdw@gmail.com> <20261223073441.95146-1-wangliang.w@bytedance.com> <20261223074201.24400-1-ilskdw@gmail.com>
X-Lms-Return-Path: <lba+26b2ce386+ec9855+vger.kernel.org+wangliang.w@bytedance.com>
Subject: Re: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 17:18:47 +0800
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit

Thanks, that split makes sense to me, subject to the maintainers agreeing:
keep the allocation-free migration fix in net, and handle the shared
cache-lifetime problem in net-next as a follow-up covering both snooping
and netlink replacement. I will keep my separate v3 unpublished. The
net-next status page currently says it is closed until January 4.

I have prepared a test contribution directly on top of your v9
test_vxlan_snoop_move.sh. It retains the four existing cases and adds:

- the same link-local VTEP address moving between two lower interfaces
  and moving back, with FDB and delivery checks;
- a settled-remote notification check with a marker entry proving that
  the monitor has subscribed before checking for unwanted events;
- concurrent global/link-local snoops, followed by checks that the last
  remote and interface are learned;
- online/allowed CPU intersection, lost-affinity SKIP handling, and an
  explicit IPv6 prerequisite. Missing taskset skips only the cached-route
  case. The existing DAD and namespace-setup skip behavior is retained.

The concurrent case checks snoop writer state after traffic settles. It
is deliberately separate from a test forcing the TX cache-refill window,
which belongs with the proposed cache-lifetime follow-up.

Validation used your declared c7e9456f54e0 net baseline and both v9 patches,
with an x86_64 two-CPU QEMU guest on the supplied Linux VM:

- Your original script: all four checks pass.
- Enhanced script: all eight checks pass in normal, restricted-affinity,
  offline-CPU and inherited-DAD runs.
- IPv6-disabled and unavailable-namespace cases: SKIP as expected.
- Missing taskset: only the cached-route case skips; the other seven
  checks pass.
- Matching unpatched kernel: the original cached-route, link-local and
  static-via cases fail, while the dynamic-via case passes.
- Fresh GCC W=1 builds, shellcheck -x -e SC2317 -e SC2329, bash syntax,
  and checkpatch for the contribution: pass without new warnings.

The added cases also detect the missing behavior on the unpatched
control. The test contribution does not change your kernel patch.

For that follow-up, I will start from your pinned-via semantics and cover
vxlan_snoop() and vxlan_fdb_replace() together. The controlled test should
pause TX after it has captured the old remote, migrate on the other CPU,
and then let the old route lookup/refill finish after the reset interval.
Any test-only gating will be disclosed and kept out of production code.
Your offer to review and test that work would be very helpful.

The test contribution now carries my DCO sign-off and follows as a
separate patch on top of v9. The validation results are reported above;
no Reviewed-by or Tested-by endorsement is attached.

Wang Liang
