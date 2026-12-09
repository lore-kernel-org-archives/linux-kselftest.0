Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809001;
	b=O5JOxMeZUnPARY8YeZciZY+wRf391PYO514MQl9gRMhYSszMfswKNJ8Eq46EAq8KxLSP
	 ghXyeAl1FqmdqK4U5dN5V+6H7EmGUIwaOaIf4s2lGxL4sZVebxSNXNmo1X/u0o6w3GrOS
	 Nex0Z9MPFY1rFkFMdups/q+QLrxjrsfjY5XW+9aa74H7BU1X+AMFYc6ZlziZl1reml8LT
	 qj5OMrqHg/N0Pdkc/Uix/eVdDp1VWyqOU0rMA5JDMb5/n9Wafer+x0veeNaWxlafmmsQd
	 Gfsz/DNsJZa5xzMi5mln6ee0+FsD8Tqd4GzYuE06J6Yjh8Rqsh5la3+VhGRLFPOtCvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809001;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=azPG8FdowGz2bqBYMoyg+MMwSsvEB1nZnpTJmzd5KOU=;
	b=gMI/sBp6eP3HwmnLtfDObxVikglUuIeFQKFf0Z5m39vkrB9zKNQCT29og7ostxH7sd8p
	 1NJfy5olAJ597+fPIlKxL0OVL/8Q9WftgFGg3jwYmhcNNaQfpRgk8TEW58cq0O8kivRSa
	 KoEtKrCRQA+sFFLX9GvuRNQqxQVrV0PRRaVBpsxml+3/6GSNFq3zWbfGIKeA4FWzPjO1b
	 D/wcDsriv6HYJam0a5LAvRB+iRMDxhUDA7cg9Eu14P5+4xPPW4pLlQSd8PJJ9uuxPpb/B
	 34RiCfkFNPtnoxlfLkO2VVQxte1OeNQIykUqAE0+zJZh1NReomJ87Oc1MyzcZqM2PHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7PxYFF;
	arc=none smtp.remote-ip=95.215.58.14
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDF8606A699
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDF8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7PxYFF
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fN0WBoMkGrnDZOVeAl15v1CQczrsCMv2seRM+q/W4ZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808998; v=1; x=1797413798;
 b=kY7PxYFFCIZ2MvQGrsePAlTHGNHz0ctOxTxdyoBdKob++T/X6Hbo4pHDewuOtQT9RyL6E2Pj
 31/Z4CBMn9uXwQ8pA96fULnv0Ht0bRzUyyf7b3CXeBQh88gFwdrpYdflwZK9RTmEL1B/XJMTfJp
 2CF8ke5WKpyjTMZmN3xL8FdQ=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 30c50ef54fc95f03;
	Wed, 09 Dec 2026 09:36:38 +0000
X-Mizu-Trace-ID: 30c50ef54fc95f03
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next RFC 0/2] Add SRv6 OAM packet mirroring
Date: Wed, 09 Dec 2026 17:35:59 +0800
Message-Id: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDA0MT3eLUdLP4/MRcXTPTVFNTQzMjQ/NkUyWg8oKi1LTMCrBR0Up5qSW
 6eakVJSCJIDdnpdjaWgAefmkuawAAAA==
X-Change-ID: 20261014-seg6_oam-65e5516217c5
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
 Ido Schimmel <idosch@nvidia.com>, Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

RFC 9259 defines the OAM flag in the IPv6 Segment Routing Header
(SRH) to let segment endpoints export selected packets for telemetry.
This series adds receive-side support for that flag at Linux
seg6local endpoints.

When OAM is enabled on the ingress interface, the kernel mirrors
packets with the OAM flag set to psample listeners in the packet's
network namespace before executing the local SID action. Each sample
includes the packet, ingress ifindex, and timestamp. A configurable
per-interface token bucket controls the mirroring rate and burst.
OAM is disabled by default and requires CONFIG_PSAMPLE=y and
CONFIG_IPV6_SEG6_LWTUNNEL=y.

Disscuss:
  * Should we also mirror the packet on egress?
  * Should we support user setting psample group? Maybe store it
    in `struct seg6_local_lwt` via netlink?
  * Any other suggestion?

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
Hangbin Liu (2):
      seg6: add seg6 oam support
      selftests: net: add SRv6 OAM psample test

 Documentation/networking/seg6-sysctl.rst        |  30 +++
 include/linux/ipv6.h                            |   3 +
 include/net/if_inet6.h                          |   5 +
 include/uapi/linux/ipv6.h                       |   3 +
 include/uapi/linux/seg6.h                       |   1 +
 net/ipv6/addrconf.c                             |  35 +++
 net/ipv6/seg6_local.c                           |  79 +++++++
 tools/include/uapi/linux/seg6.h                 |   1 +
 tools/testing/selftests/net/.gitignore          |   1 +
 tools/testing/selftests/net/Makefile            |   2 +
 tools/testing/selftests/net/config              |   2 +-
 tools/testing/selftests/net/srv6_oam_listener.c | 278 ++++++++++++++++++++++++
 tools/testing/selftests/net/srv6_oam_test.sh    | 134 ++++++++++++
 13 files changed, 573 insertions(+), 1 deletion(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261014-seg6_oam-65e5516217c5

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

