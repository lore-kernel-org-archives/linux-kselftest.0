Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001827;
	b=eJBykYQQRorbU/iTrEdYbWgtdKBturQ8MF/0OL6H8sWPro+WO5d0/Wv26bI+qyAMkXv2
	 EXl23v2kgzu572EhAJtttgH4yCrEAfTb0zR6pmAkAjI52GDlnh9fQm5khgIXYCkMrjTPm
	 SLbpn/NarVLzsjOOLI1WKVWiAZaGFwpaQ9xKzpJcWiEILCrSdajY2khujqy45v3x42TNR
	 DMj8JIphMfHstwHpP0WIzJKIIhnuLqRqI6EeV8YwDpW3h1HcvKRWBv+FLFJmNxQNO8JpE
	 9XAaE4nH/eQbfTFAgdjx8uBDmFegnqFuZxg1HyjBXoscqVYFKbojtc/N0l+6WltIlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001827;
	h=DMARC-Filter:DKIM-Signature:From:Mime-Version:X-Mailer:References:
	 Subject:Date:In-Reply-To:Cc:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Content-Type:To:Message-Id:X-Original-From;
	bh=TuH8qGWjw6/tUr/ghvCQH4mNPUoRk3Uf9gNS3TQPwdc=;
	b=cKruCbAvCWFMLFzggR6rpC+NR6Sa+CauIFQOMVo4r/8RoMqW3v9blF0e+sId3PhnrPcv
	 Y8z6Vxpvz2pKJXKWRUK5Rd5Pkc840ckdOY+4bsUVnwj9rCmYcfg86IIy+wZMoFgEVdvLZ
	 xACwwJsqIRFQCvX6q9iP/3CWEvEKT2HlluludP/HUxPNHSpu782Lji99HBfTeGsn2240e
	 9XUC7MPomhEKNZUWhsMGziu0nS93/fmV2zTDjeBP2JEuf8mGV11s28DZooqi7g1sSlVtM
	 o/jaUcxg+rPGahbLROzaT9wABVUQ8OACbyB7mdWCUmto2z/A1dDyagwz9dNBKEq29gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pU0tJRVN;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E72606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pU0tJRVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798001822; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TuH8qGWjw6/tUr/ghvCQH4mNPUoRk3Uf9gNS3TQPwdc=;
 b=pU0tJRVN/8wSPB2sEDJ+c5tI5o3H7+XGKyukXZGlr89Ib2eceWHg41GbrmwQ51XzySwkYV
 yn+3rOPwhfwFOztB4QGawt3njduOba6+VEdfdvRk6upgyUaoPCkqtfvai/oECsesyxcZO7
 gK0CbC4mlgjhT2ngmva3C6yKB0Xoj5uSzyF0j4CuzmXNFhSRoqyjSs5wpeZ409ObA/vkvY
 iPt2IcHcsuMFRQVxRq/1p85H84LMpi6BWda6uBFRDiuXcE5pVnZoZDzfgBN1smBdilOaV1
 Sjz7jIypHrLfN+ml/vZQJkHy7CpmXxn5ydx0xo3witkcmZBcTFNkexyJhsIDBQ==
From: "Wang Liang" <wangliang.w@bytedance.com>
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
References: <20261217122929.38361-1-wangliang.w@bytedance.com>
Subject: Re: [PATCH net v2 0/2] vxlan: invalidate cached routes on learned MAC migration
Date: Wed, 23 Dec 2026 12:56:53 +0800
In-Reply-To: <20261217122929.38361-1-wangliang.w@bytedance.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"Wang Liang" <wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b2b549d+cb701e+vger.kernel.org+wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: <netdev@vger.kernel.org>
Message-Id: <20261223045653.14637-1-wangliang.w@bytedance.com>
X-Original-From: Wang Liang <wangliang.w@bytedance.com>

Thank you for the review. The findings are legitimate, and I am preparing
v3. This reply covers both reviewed patches in the series.

Patch 1, main-1-0 (stale remote_ifindex):
The migration condition compares the address and interface, but v2 changes
only the address. The interface mismatch therefore persists, causing
repeated invalidation and leaving scoped IPv6 transmissions on the wrong
interface. V3 will update the address and interface together and add
interface-only and global/link-local migration coverage, including checks
that a settled destination does not produce repeated migration events.

Patch 1, main-3-3 (concurrent stale-route refill):
The timestamp reset does not synchronize with a transmitter that has
already copied the old address. Such a transmitter can refill the cache
with the old route after the reset. Matching vxlan_fdb_replace() does not
solve that problem, because the same window exists there. V3 will publish
a new remote-destination object with its own cache using RCU, keeping
in-flight transmitters on the old object and cache until reclamation.
The same replacement approach will cover userspace FDB updates, including
notification-error rollback. Migration writers will use the FDB lock and
recheck the entry before publication; the TX path will not take a new lock.

Patch 2, main-3-2 (offline CPU selection):
Cpus_allowed_list can include offline CPUs. V3 will intersect it with the
online CPU set and verify that each selected CPU can be used for affinity.
Unavailable CPUs will be skipped rather than reported as forwarding bugs.

Patch 2, main-2-0 (SKIP converted into FAIL):
The setup helper's ksft_skip result is currently converted into a failure.
V3 will preserve that result and explicitly skip the IPv6 case when IPv6
is unavailable, while retaining FAIL for unexpected setup errors.

Patch 2, sashiko-gemini-382db12e (inherited DAD configuration):
The all.accept_dad value can be inherited, so setting only default is not
sufficient. V3 will set both all.accept_dad and default.accept_dad to zero
inside the temporary IPv6 namespaces before creating interfaces.

For the separate discovery-information request: the original issue was
identified by code inspection of a supplied cache-invalidation proposal,
with LLM assistance, and then reproduced using network namespaces and
unpatched/patched two-CPU upstream kernel guests. No production incident
was established in this investigation. The sequential tests did not
exercise the concurrent refill window identified by this review. V3 will
clearly distinguish that original validation from the new test results.

Review: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217122929.38361-1-wangliang.w%40bytedance.com

pw-bot: cr
