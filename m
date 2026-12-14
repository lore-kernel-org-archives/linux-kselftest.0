Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227556;
	b=NDCNYYhT0Hal8Z5AjyLgpgG9GpEIaP10IuJWd1+vtMeMVAT/SBqo1x6IbDlWTrES7lj4
	 yq5H7pwLC4Gl5DybaQLmmnpIcUYZW/M6uiokw4x3lWvXejksyOcXcRCslxG1ExEkyfuWL
	 Jqm6nV7Fj2WqsJ16LKotDYZJMW1EPSc9Q5iOc6jDzgRt9T39y5MP6CmhcJs0WybUBcMcA
	 4NoCATCPmfE3KMb51KVXD0ZD2+IjQRHrAmJgT2p9vPQAuW4MyKTZeKtK9i96Kadw3QV+C
	 XercoiQ1Q+MBl7WRsrGMFQPfH7BHP8CRoy8JlubWsT/BRpx6BYGPB8du10zwtBEREjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227556;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=CZgkkHlYXq9kDpRG2Smn9MU7ByJgj3yYTW9YVDCNgsU=;
	b=eiypvL6VJxaEeaQn4Ny3HWsfKdt6H/DNzcmmgsidfD50J9JMCpUSf5UE0twll3dvHXsc
	 06IYvgDSRkhLzH/UUOrFLXfAFVj99X70Auxmmwhp6beKtf9hR0uhm/4SxU2pGMutkF/Ii
	 jddem0Dnt9zgVsZo3hNMrTpMqg3VH5x8eQjZVu9hZR9IycKVWRAHMwweVpoj9RPL1AhmP
	 qozYIoFf3hW4LpMY22cygEBEsQH30L7uycB449BxDY9hlrv0IT3UEnCiG7uAfdbI2lmzs
	 J6ps9d3DdHTPvJ8S7kWYoC6GHctUyRdFhQs31ef1UrvU4sJJxbkfHv0PKF+nTK38WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="F8NJ/8lk";
	arc=none smtp.remote-ip=95.215.58.70
Received: from mta1.migadu.com (out-70.mta1.migadu.com [95.215.58.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02C4606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 05:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F8NJ/8lk
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YMG34EN7M0DLd4/tlW5usyKG2Hd7LIc7xABmgQiZnAY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797227553; v=1; x=1797832353;
 b=F8NJ/8lkAcH19Pu5t3lXrlQnrUCidN3TcYJ/pIo54Vm5Kz3yS5IZe97XQmPdgoF31D/sLUfS
 BKw23lvRF3atqsapM1k+tgxdGr7cYypjnRPLi/OHpBJurgqDUsR93hSGRS06BKih2PZ+DvfAnV9
 ku3aayC96oLrOxgbib0ORuYA=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a0b90aad285ca81;
	Mon, 14 Dec 2026 05:52:33 +0000
X-Mizu-Trace-ID: 1a0b90aad285ca81
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 00:52:24 -0500
Subject: [PATCH nf] selftests: netfilter: nft_fib.sh: disable forwarding in
 ns2
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-selftests-nft-fib-host-forwarding-v1-1-cceb6bbd8a20@linux.dev>
X-B4-Tracking: v=1; b=H4sIABeEH2sC/x2NwQrCQAxEf6XkbMBdrYi/Ih623aQNSFaSRYXSf
 zd4mzfwZjZwMiGH27CB0VtcmgakwwDzWnQhlBoM+ZgvKaczsnzR6cmdvDsq92gmXJtHaPYpVkU
 XnEs55TSO1zoxxNbLKMT/zx2U4bHvPwmDzap7AAAA
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 Shuah Khan <shuah@kernel.org>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

The VRF test in nft_fib.sh adds a default route via ns2 to nsrouter and
expects pings to 10.9.9.2 to fail. It then checks that the dynamic sets
fed by the fib rules hold no keys besides the expected ones.

ns2 is meant to be an end host, but with the default
net.core.devconf_inherit_init_net=0 a new netns copies the IPv4 devconf
of init_net. On a host with ip_forward=1, ns2 routes these pings back to
nsrouter through its own default route, and they bounce between the two
until the TTL runs out. The extra keys fail the test:

  FAIL: fibif4 not empty
  ...
  elements = { "veth1" . 10.0.1.99 . "veth0" counter packets 62 bytes 5208,
               "veth1" . 10.9.9.1 . "veth1" counter packets 31 bytes 2604,
               "veth1" . 10.9.9.2 . "veth1" counter packets 31 bytes 2604 }
  ...
  FAIL: fib expression address types match (iif not in vrf)

Disable IPv4 forwarding in ns2.

Fixes: 996d62ece0313 ("selftests: netfilter: nft_fib.sh: add type and oif tests with and without VRFs")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 tools/testing/selftests/net/netfilter/nft_fib.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f0578..80e0c07793223 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -277,6 +277,9 @@ ip -net "$ns2" addr add dead:2::99/64 dev eth0 nodad
 ip -net "$ns2" route add default via 10.0.2.1
 ip -net "$ns2" route add default via dead:2::1
 
+# Keep ns2 an end host, it may inherit ip_forward=1 from init_net.
+ip netns exec "$ns2" sysctl -q net.ipv4.ip_forward=0
+
 test_ping() {
   local daddr4=$1
   local daddr6=$2

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-fix-selftests-nft-fib-host-forwarding-caa321558dbf

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

