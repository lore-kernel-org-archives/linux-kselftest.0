Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679850;
	b=cnOiNkbU9UyC/ff7KegoB6YCuBguhjxD1t8EqjVrUFq+9mxi0/6g0dSkXSGJDzkJwjbk
	 SWFybBeSvKYIqjOYPRcS5ux2CEIzlsXRIbF6oxFytwg7imlKqnfomfwLNZiiM6mcCZLyJ
	 zfr69x3EZ2zmvLT43P+l3/BmPSESRbWl543C5YMS7t2CnCW/ZaCWjbEbzqPQr/u2SWQuE
	 bipzZglVDqulnQlIWqlNtHFURY0nwXCmPitivr6GFb2nK7KrB2suDspAF78Y8f0UXMvXF
	 UC0MSpyLrM0Q62Xo8giH9VRJkrc7Eb+mgD2rDg8ZLmKp6SmeeY7l5cEBX3vKCcmN5Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
	b=zzxpSI3N9Pak73pl8xPAN2XqawvI2pL3Z6aeB5iJzUlMu/ndhJQfUR5W+zD9O+YUCTeD
	 9EvK5YBzfqCKNm46XvTcmaVHyXtbQcWtu1wncu/AWMubXGIoFuxKmLfrb7haUMr0qH9n1
	 vq6xGLZxmop9uq6H0Xb958H7TpTS5hTDWmvUqLjK2VKaNvqiCHworCHKHRVVy4xIN+95D
	 8F0XIgAgjr2q3KEL/WS8Onw29XqJU6sJMyWOxLy0pHdYPdgknarMo9cbrNSOdzIWrOc1d
	 4TWjciTiunZH5aeWf6t4M5cGNM6GDAhBMNdguH5yfRnYtAYCqYgKD9+VNtmP4XOfatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="x/jxODQq";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88556606A33A
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88556606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x/jxODQq
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598f0c533fso123168966b.0
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 03:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679848; x=1798284648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=x/jxODQqNRygU1fdtZWZhjqmoYeJzFZm5qYKDyhGVUcJOMsb6E++Ok5a8Y0UvvBA0a
         L2BWwME/onMNJYqX9qkO65ovSFNngyW8Lvdyjw3xiyIKD9oc3i1A6A7cPAh0ekTS0hxA
         kV2AkrYPhHn3b6JAmZbd4NoYL8e2XdaMUlnzNjgoVsh1R6EZhxjY/k0IXv2sUcNpJPww
         LVWNye0EgIuZk83yr11b1y6mWUHjL9V4szrFEGo9aotly9vaSFFtFV4jld/3U9Excv4c
         7qfsYEPXAK/3+hKN0xqz0JH+/TOatS9FIowcMnt5tB0u/9xDLhsSW1vNaQwIrIIbz0Z8
         2a3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679848; x=1798284648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=ORriUsqusBb7Ewg/pfzBREcp4woXiAFG+h5c45WBUUV4FQvXRmFTGjYNTGf8IuR3cw
         0PKsAmXI9aaBPnL8+75dYoLWix9W4EGOdQFQse0Pyrp6wbXUXzJyxwkUg1h1u3mRJyu4
         MaGgyq46zDuLhZYF3acu7eNaSSU1AX4ih/mRWBUZNW9ziiJ10uRMIxGSL14VxUBWsoEB
         u8+xnfnD4JCEsIbaEItLrwPbhmoBd1z1ZCMZsS9J1XsjDQ5Dan+HuFmhLENt+FAfrxlA
         58CX9J7AImS9yrUvSh5grIdresyd7mrXW1qPVSTCQzd6Akazup8AHxBYZK07EzlE/pQz
         3xBw==
X-Forwarded-Encrypted: i=1; AL+hErFIThdUx55Ox+vqO4Qo5HaflGlLQTqzANrJDnb0Sk9CCcghljFckDs+7BDi0uSnPyRVhSMswT60nlw7nws5Qs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uESwkIXvb8oe31TYrc/yvUs+WTOiU0Ai9PqoPDq8ONf3YJrCWoI
	JVd5mOShHbBo7fhhZpr0yUnPwH/d1w7Vf4/B3C+iRV8TF5pvjqSZeVnYNAR/albRKA==
X-Gm-Gg: AZFdTZeXCZ3XSWjU28Y7A67+xvXU8f0HoB2u0rAle19r0TClnlZi4TzdIB0tc5LTvbt
	QkHAlUcuhHaQz9ctoNRhpe1W5CN4Aq7I3A3zOva6rj/JWZKqbmw9dG2f7PtfYv4q32xjpHWSIhy
	CNR/fzv1q1w1W2pIXl6UVC/0aE611RuJ1nIeANr+ZLr/G/X8eIuBBlgpk0Wr6c4njWx39/zCpKa
	wpniPF7fFWbUj0/xmZdoEOicgyG3mr6qhaAe0JF24AZorKzxs9e2xceJhbmtqSAyNH0CEEr6Yhp
	SXI0JhRSr2b3Ixl0TuHt3txnXjlzrJjKVTs1x4KM6jSKxQ5wDZxVXXS87KFjVS13kVCXIqJnied
	y7bi+1nq9hmrbYBb/QQemx1BEyeMOEKcKH8osEKIkOrh/EvphZ6MC78wx8A7+trkepzwktHUkbA
	3Bksx1m7o0JiIcBNaX9Rs6j880bKzuyTyk8VpHke3XtHRgprUoyd4/ojgyrZ9yo1YdpCNbxIRbP
	RHUpr2/x3j8MyXYdA/wRPDcMMjukkL7hXgN1GfYWot1q0K1BqmS+4ujuy/l9MOwYL6RQWWvFvUF
	MGMHDZRRBQ3TdDzQhQf6MbOONQxtYxvBokQ1rpzz9NWfGL6K13RLmDfgjKa30Dzh2c7sYvfy7rs
	KUMipB/+FOEMGT45aTCCMmm17OrJ2pBpGO8GBjWiQJtKsZI8OMXoBQdBXoCKpyTx5hKubNHxU4Q
	loplX1O/PFlYIgb/A58wED8Fz/WFJ4s4uwzJlm3qES3hJszSVSKcdGu6UVHvUzyyGHbjeVNkfsm
	sMHax48v8IoTrOxFY/9qx8swbp2YmknPM/6Fc4VYIvS2WCG7B29eaUhQejj/AqevgHdAtFEEm1+
	CytNDj1V9NSNKEGfbD6jcrF+bYwmIdGj0LjUUMxtKau6fsKWzOaZ330=
X-Received: by 2002:a17:907:86a0:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c599c693a9emr62829566b.22.1797679847953;
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Sat, 19 Dec 2026 12:30:40 +0100
Message-ID: <20261219113041.2591059-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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

With the address on a vlan filtering bridge itself, the forward path
takes the bridge PVID and reports a port that sends that VLAN untagged
as DEV_PATH_BR_VLAN_KEEP: the flow carries no VLAN. An untagged frame
from the port belongs to the PVID of the port in the bridge, and it
reaches the bridge device untagged only if the bridge has that VLAN
untagged as well. If it does not, the frame still matches the flow and
is routed with the flow's route and NAT, out of the VLAN it came from.

KEEP is also what a bridge without VLAN filtering reports, and what a
port reports that sends the VLAN of a VLAN device on the bridge tagged.
In both the frames from the port carry what the flow expects; the second
is the case where the last VLAN of the flow is the bridge VLAN. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN. When that is not the bridge PVID,
the forward path still looks the host up in the bridge PVID, so the flow
exists only when the bridge knows the host there, from a static entry or
from tagged frames.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 699cfa3441cc3..82ba8f0bdd5cb 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -120,6 +120,33 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port keeps the vlan of a vlan device on the bridge, which it sends
+ * tagged, or the bridge pvid, which it sends untagged. In the second case it
+ * takes an untagged frame into its own pvid, and the frame reaches the bridge
+ * untagged, as the flow expects, only if the bridge has that vlan untagged.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     const struct nft_forward_info *info,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	u16 pvid;
+
+	if (info->num_encaps &&
+	    info->encap[info->num_encaps - 1].id == path->bridge.vlan_id &&
+	    info->encap[info->num_encaps - 1].proto == path->bridge.vlan_proto)
+		return true;
+
+	if (i + 1 >= stack->num_paths ||
+	    br_vlan_get_pvid_rcu(stack->path[i + 1].dev, &pvid) ||
+	    br_vlan_get_info_rcu(path->dev, pvid, &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_BRENTRY) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -196,6 +223,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, info, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

