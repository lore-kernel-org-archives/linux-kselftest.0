Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291317;
	b=0OTVb4rju3g8mvkhWo3RQsSjGXYzziAsGlRvP9tIt25MqgPMjvMsD/Fo8WoWMPBrktam
	 AMxt5bLRcdUf/84rs5Dvvy1OGK1wLqzFxDiNEBgdzwERvAMY4Q2Eh6wjdLw34BonqR3b7
	 fnOzY+ScOMYrrG7QGxxXI/UlxIYvQO+eSArCN+jlqfU3e/DNr5XLuH19GE4mrmFIWk4u3
	 NpgSuVa4xMyHDSrBuW/U8Y+2m+bXUUDLCTNGEQZ9zQyy/7KR/yYg/QkOC7pkUV9TVAjxZ
	 UEgR3Fap+NMBjqsnxk5JJAP8gczty28wd0AmVUXxT/lksvDS+qiZdW7Rs3HwMw4Xq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
	b=uwzhDNmzUwqzTr/hgJo5UYcvq5wSp6ERBQ66V28Hdx6zFmnzyNWVI37EpXInGonAXSUP
	 WkEqz8nFqqDhidgMh6/8NvmabbyR4WlOWyw4oRwTAzt6fMs05AeyjvG+x5r2ndupGqDZT
	 LAkR5BzXJtvD0VUN3mqXkGMSi3mCy9Ug39sTqnvIhfrsRXpcbqDy7Z+VsDvtYG2gmQV+K
	 tyUk9CH01uxTSvdo2QITmmOFjWIoGFWVvT6LX4zUaPosk6jj8BIShy3hPH7A8Lg4asca9
	 H4bYXx+0CIGekc2XRM1VfVo9ZbeAeE6drd84tBU7/5RjsRun39CrmdDaoXBlxPADPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="s4tiDF/P";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFC460A263E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFC460A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=s4tiDF/P
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso128573eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291316; x=1797896116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
        b=s4tiDF/PJ2bMBMjZVqtP1e0x5JvRQe4Zw8XQnYiK/RvmraZYZd8qdNA3vfVNUSSljq
         l+MdF1gW+NZV6Zx9YKmmRfQnw6kr9nDHyzvvqJMM6O7di31SyZIfrwXsSUUwLIGp14u7
         qhcpfN8WYEr2DdACjhljeq+yhqS+Mog6a6OOeiXCYKdTZpRPF3FcR4ZdSFDgoEOnrYGc
         0555nz+j4Q9rm6aeGA5Ra6NphTYVVrtDgIRey3MLW66OL3IWPd75Tp7sO1DDyM2bLMYf
         50FpTmN1dkE/uamtUjqzpsxtzyjO9Uyn/z8jnSgEa684DVmHgn36jm3N86js6obEkqY+
         CQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291316; x=1797896116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
        b=nYYUEF2t8g/Vf1Ix5lLQrpgu3H8XLSeSEKepsOzy1Jq6xVCnIDU6+cuipoB8faadvJ
         PDHGycG8VFJ+Vd9cskwLGRKr2J/CTMWwAEpbgnNFM/AsA8ChCaRqC0QqO/4rJF8kYjb0
         ZvDsej4KnGCSNGksl1U6XqdGeRlaS36ypue1S5hnHGlzuL1JWCF1/WKDstzDCmrgRYsX
         hU2Gdu5IUvDLtngKtC548CXbsOC/FG8hlQMwSQrt9RTb1WVSNH7ne3DO5pWZ1UAhh6aK
         IPIBJlvwAdgx2r6SHRa+rEiqCRk09RoGEmtD5xStqglmcIRn6/fS4YIUuNx4lBXdRRst
         9a5w==
X-Forwarded-Encrypted: i=1; AL+hErGyYrwlk/7KJKOonLbuld8tF6303B6U/AZsjEoX68YYWoK2hbAszkZ6Z9IwrJgLlOnJFYVi5GHxqOPJXFYocIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNSO9WWanvfp8Rtw8erJToXBTB0V2HDpl3ykko5iwSxDC76hpE
	bPYEMTYAvj4vpIBpaYw3SJq3/Vzgnp1quWi5Y5wTxjYU2N6rDc2iqWZt6SEKHJQaJA0=
X-Gm-Gg: AZFdTZeyu1CcZ7LU/B2UN+tPouBlNdoOLeIQggyDqvJzOksISsti/mde4/3r0gYSJtN
	rzv4G9WkUfbjnTd9cXPyY+GoHpEZLgZ/FRno+M+ONownQVxfheS3jAWG9GR40dpLgQmQGA0J9+u
	WlLDX+Jbh89aaqnmjcIIGR7xQddcqzbIF5e8112DGWJv7QKN2ZGuqmOOiEy9ErO0YY/0IfJcD76
	/POPDjdYku/Vivb+TXuIdbyfr5H46Ka4VCk/ZdEUrZNLlZPJ2tUQu08XOY6jVyZsZZLhQ7tcMcc
	6e3qYKv9ow3Od5XSaeWHHfmLQ6icfWEK9BuCzBF18QPGL7Wjr1cMstfK5q7++YjoJQXQjBn3jUf
	CryPoREc5KIeJY8Gj6mbFohVBZAOtLQ5wVaQ6K30xhxcJLYsaGVMkOAEHpptHwosIVcsmgKhjvA
	Mp7FCwrseciKka0W1uSkSQkSj5abAeVp/ShVRe0FaFJL2sZdGzI5uZip752maBJK32W45A1WwyW
	p+f4i0EFs9UPJMBbvSXtM62bfilqpeG0Y1ozcyr9kCbX+PQ9I8K3EwpA6RUCKCtqJ05vpY6+P1Z
	JwxhvE3CGuE4ka6H2hyCbtRgMEgtHDMzXYJXZIKpoPiRAc2dwfob+eUsRHOwQLRgyW4AT6LQ14a
	yVOalBTqPwnuXSrEtHIgBXSwxhGk=
X-Received: by 2002:a05:693c:3b07:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389fc9305b5mr10581493eec.11.1797291315719;
        Mon, 14 Dec 2026 15:35:15 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:14 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 09/12] amt: add netlink attributes for an IPv6 outer transport
Date: Mon, 14 Dec 2026 23:34:51 +0000
Message-ID: <20261214233455.666983-10-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

Every path of the relay and the gateway can now run over an IPv6 outer
transport, but nothing can create such a device. Add the attributes that
do:

 - IFLA_AMT_LOCAL_IP6, the local IPv6 address. It selects IPv6 as the
   outer transport and excludes IFLA_AMT_LOCAL_IP.
 - IFLA_AMT_DISCOVERY_IP6, the address a gateway sends its Relay
   Discovery to, in the family of its local address, as both ends use
   one outer transport.
 - IFLA_AMT_REMOTE_IP6, the relay address the gateway learned. Like
   IFLA_AMT_REMOTE_IP it is only reported; the policy rejects it on
   input.

amt_fill_info() reports the addresses of the device's outer family.
IFLA_AMT_LOCAL_IP6 is refused with -EAFNOSUPPORT without CONFIG_IPV6,
rather than creating an IPv4 device with no local address. An IPv6 local
or discovery address is refused when unspecified, loopback, multicast or
IPv4-mapped, the last because the V6ONLY socket could never send from or
to it.

IFLA_AMT_LOCAL_IP and IFLA_AMT_DISCOVERY_IP cannot carry 16 bytes: net
requires exactly four ("amt: require an exact IPv4-sized
IFLA_AMT_{LOCAL,DISCOVERY}_IP"), so the IPv6 addresses get attributes of
their own, as in vxlan and geneve. A kernel that does not know them
ignores them and fails for lack of a local address, so userspace can
tell. They are appended to the enum, so existing values do not change;
strict_start_type makes the policy validate them and later attributes
strictly, with an exact 16-byte length.

A relay has always ignored IFLA_AMT_DISCOVERY_IP, so an IPv4 relay still
accepts it. An IPv6 relay has no existing users and rejects a discovery
address of either family, and an IPv4 relay rejects
IFLA_AMT_DISCOVERY_IP6.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c        | 157 ++++++++++++++++++++++++++++++---------
 include/uapi/linux/amt.h |  13 ++++
 2 files changed, 134 insertions(+), 36 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 69e0be4e1..c13814a60 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -4014,6 +4014,7 @@ static void amt_link_setup(struct net_device *dev)
 }
 
 static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
+	[IFLA_AMT_UNSPEC]	= { .strict_start_type = IFLA_AMT_LOCAL_IP6 },
 	[IFLA_AMT_MODE]		= { .type = NLA_U32 },
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
@@ -4022,6 +4023,10 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
 	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
+	[IFLA_AMT_LOCAL_IP6]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_DISCOVERY_IP6] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_REMOTE_IP6]	= { .type = NLA_REJECT },
 };
 
 static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
@@ -4048,16 +4053,49 @@ static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
 		return -EINVAL;
 	}
 
-	if (!data[IFLA_AMT_LOCAL_IP]) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_DISCOVERY_IP],
-				    "Local attribute is required");
+	if (!data[IFLA_AMT_LOCAL_IP] && !data[IFLA_AMT_LOCAL_IP6]) {
+		NL_SET_ERR_MSG_MOD(extack, "Local attribute is required");
 		return -EINVAL;
 	}
 
-	if (!data[IFLA_AMT_DISCOVERY_IP] &&
-	    nla_get_u32(data[IFLA_AMT_MODE]) == AMT_MODE_GATEWAY) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP],
-				    "Discovery attribute is required");
+	if (data[IFLA_AMT_LOCAL_IP] && data[IFLA_AMT_LOCAL_IP6]) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+				    "Local IPv4 and IPv6 are mutually exclusive");
+		return -EINVAL;
+	}
+
+	if (data[IFLA_AMT_LOCAL_IP6] && !IS_ENABLED(CONFIG_IPV6)) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+				    "IPv6 support is disabled");
+		return -EAFNOSUPPORT;
+	}
+
+	if (nla_get_u32(data[IFLA_AMT_MODE]) != AMT_MODE_GATEWAY) {
+		struct nlattr *disc = data[IFLA_AMT_DISCOVERY_IP6];
+
+		/* An IPv4 relay has always ignored IFLA_AMT_DISCOVERY_IP; an
+		 * IPv6 one has no such users and rejects both families.
+		 */
+		if (!disc && data[IFLA_AMT_LOCAL_IP6])
+			disc = data[IFLA_AMT_DISCOVERY_IP];
+		if (disc) {
+			NL_SET_ERR_MSG_ATTR(extack, disc,
+					    "Discovery is only valid in gateway mode");
+			return -EINVAL;
+		}
+		return 0;
+	}
+
+	if (data[IFLA_AMT_LOCAL_IP6] ? !data[IFLA_AMT_DISCOVERY_IP6] :
+				       !data[IFLA_AMT_DISCOVERY_IP]) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Discovery attribute of the local family is required");
+		return -EINVAL;
+	}
+
+	if (data[IFLA_AMT_DISCOVERY_IP] && data[IFLA_AMT_DISCOVERY_IP6]) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_DISCOVERY_IP6],
+				    "Discovery IPv4 and IPv6 are mutually exclusive");
 		return -EINVAL;
 	}
 
@@ -4108,13 +4146,25 @@ static int amt_newlink(struct net_device *dev,
 		goto err;
 	}
 
-	amt->local_ip = nla_get_in_addr(data[IFLA_AMT_LOCAL_IP]);
-	if (ipv4_is_loopback(amt->local_ip) ||
-	    ipv4_is_zeronet(amt->local_ip) ||
-	    ipv4_is_multicast(amt->local_ip)) {
-		NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_LOCAL_IP],
-				    "Invalid Local address");
-		goto err;
+	if (data[IFLA_AMT_LOCAL_IP6]) {
+		amt->local_ipv6 = nla_get_in6_addr(data[IFLA_AMT_LOCAL_IP6]);
+		if (ipv6_addr_loopback(&amt->local_ipv6) ||
+		    ipv6_addr_any(&amt->local_ipv6) ||
+		    ipv6_addr_is_multicast(&amt->local_ipv6) ||
+		    ipv6_addr_v4mapped(&amt->local_ipv6)) {
+			NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+					    "Invalid Local IPv6 address");
+			goto err;
+		}
+	} else {
+		amt->local_ip = nla_get_in_addr(data[IFLA_AMT_LOCAL_IP]);
+		if (ipv4_is_loopback(amt->local_ip) ||
+		    ipv4_is_zeronet(amt->local_ip) ||
+		    ipv4_is_multicast(amt->local_ip)) {
+			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_LOCAL_IP],
+					    "Invalid Local address");
+			goto err;
+		}
 	}
 
 	amt->relay_port = nla_get_be16_default(data[IFLA_AMT_RELAY_PORT],
@@ -4137,24 +4187,35 @@ static int amt_newlink(struct net_device *dev,
 		dev->max_mtu = dev->mtu;
 		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	} else {
-		if (!data[IFLA_AMT_DISCOVERY_IP]) {
-			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
-					    "discovery must be set in gateway mode");
-			goto err;
-		}
 		if (!amt->gw_port) {
 			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
 					    "gateway port must not be 0");
 			goto err;
 		}
-		WRITE_ONCE(amt->remote_ip, 0);
-		amt->discovery_ip = nla_get_in_addr(data[IFLA_AMT_DISCOVERY_IP]);
-		if (ipv4_is_loopback(amt->discovery_ip) ||
-		    ipv4_is_zeronet(amt->discovery_ip) ||
-		    ipv4_is_multicast(amt->discovery_ip)) {
-			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
-					    "discovery must be unicast");
-			goto err;
+		if (data[IFLA_AMT_DISCOVERY_IP6]) {
+			struct nlattr *attr = data[IFLA_AMT_DISCOVERY_IP6];
+
+			amt->discovery_ipv6 = nla_get_in6_addr(attr);
+			if (ipv6_addr_loopback(&amt->discovery_ipv6) ||
+			    ipv6_addr_any(&amt->discovery_ipv6) ||
+			    ipv6_addr_is_multicast(&amt->discovery_ipv6) ||
+			    ipv6_addr_v4mapped(&amt->discovery_ipv6)) {
+				NL_SET_ERR_MSG_ATTR(extack, attr,
+						    "discovery must be unicast");
+				goto err;
+			}
+		} else {
+			WRITE_ONCE(amt->remote_ip, 0);
+			amt->discovery_ip =
+				nla_get_in_addr(data[IFLA_AMT_DISCOVERY_IP]);
+			if (ipv4_is_loopback(amt->discovery_ip) ||
+			    ipv4_is_zeronet(amt->discovery_ip) ||
+			    ipv4_is_multicast(amt->discovery_ip)) {
+				NL_SET_ERR_MSG_ATTR(extack,
+						    tb[IFLA_AMT_DISCOVERY_IP],
+						    "discovery must be unicast");
+				goto err;
+			}
 		}
 
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
@@ -4208,7 +4269,25 @@ static size_t amt_get_size(const struct net_device *dev)
 	       nla_total_size(sizeof(__u32)) + /* IFLA_MAX_TUNNELS */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_DISCOVERY_IP */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_REMOTE_IP */
-	       nla_total_size(sizeof(__be32)); /* IFLA_AMT_LOCAL_IP */
+	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_LOCAL_IP */
+	       /* {LOCAL,DISCOVERY,REMOTE}_IP6: sized for both families. */
+	       3 * nla_total_size(sizeof(struct in6_addr));
+}
+
+static int amt_fill_addr6(struct sk_buff *skb, const struct amt_dev *amt)
+{
+	struct in6_addr remote6;
+
+	if (nla_put_in6_addr(skb, IFLA_AMT_LOCAL_IP6, &amt->local_ipv6))
+		return -EMSGSIZE;
+	if (amt->mode == AMT_MODE_GATEWAY &&
+	    nla_put_in6_addr(skb, IFLA_AMT_DISCOVERY_IP6, &amt->discovery_ipv6))
+		return -EMSGSIZE;
+	amt_get_remote_ipv6(amt, &remote6);
+	if (!ipv6_addr_any(&remote6) &&
+	    nla_put_in6_addr(skb, IFLA_AMT_REMOTE_IP6, &remote6))
+		return -EMSGSIZE;
+	return 0;
 }
 
 static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
@@ -4225,15 +4304,21 @@ static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
 		goto nla_put_failure;
 	if (nla_put_u32(skb, IFLA_AMT_LINK, amt->stream_dev->ifindex))
 		goto nla_put_failure;
-	if (nla_put_in_addr(skb, IFLA_AMT_LOCAL_IP, amt->local_ip))
-		goto nla_put_failure;
-	if (nla_put_in_addr(skb, IFLA_AMT_DISCOVERY_IP, amt->discovery_ip))
-		goto nla_put_failure;
-
-	remote_ip = READ_ONCE(amt->remote_ip);
-	if (remote_ip)
-		if (nla_put_in_addr(skb, IFLA_AMT_REMOTE_IP, remote_ip))
+	if (amt_v6(amt)) {
+		if (amt_fill_addr6(skb, amt))
 			goto nla_put_failure;
+	} else {
+		if (nla_put_in_addr(skb, IFLA_AMT_LOCAL_IP, amt->local_ip))
+			goto nla_put_failure;
+		if (nla_put_in_addr(skb, IFLA_AMT_DISCOVERY_IP,
+				    amt->discovery_ip))
+			goto nla_put_failure;
+
+		remote_ip = READ_ONCE(amt->remote_ip);
+		if (remote_ip)
+			if (nla_put_in_addr(skb, IFLA_AMT_REMOTE_IP, remote_ip))
+				goto nla_put_failure;
+	}
 	if (nla_put_u32(skb, IFLA_AMT_MAX_TUNNELS, amt->max_tunnels))
 		goto nla_put_failure;
 
diff --git a/include/uapi/linux/amt.h b/include/uapi/linux/amt.h
index 2dccff417..5290ece75 100644
--- a/include/uapi/linux/amt.h
+++ b/include/uapi/linux/amt.h
@@ -54,6 +54,19 @@ enum {
 	IFLA_AMT_DISCOVERY_IP,
 	/* This attribute specify number of maximum tunnel. */
 	IFLA_AMT_MAX_TUNNELS,
+	/* This attribute specifies the local IPv6 address. It selects IPv6
+	 * as the outer transport and excludes IFLA_AMT_LOCAL_IP.
+	 */
+	IFLA_AMT_LOCAL_IP6,
+	/* This attribute specifies the IPv6 address of the relay a gateway
+	 * sends its Discovery to. It is the IPv6 form of
+	 * IFLA_AMT_DISCOVERY_IP and needs IFLA_AMT_LOCAL_IP6.
+	 */
+	IFLA_AMT_DISCOVERY_IP6,
+	/* This attribute reports the IPv6 relay address a gateway learned
+	 * from the Relay Advertisement. It is read-only.
+	 */
+	IFLA_AMT_REMOTE_IP6,
 	__IFLA_AMT_MAX,
 };
 
