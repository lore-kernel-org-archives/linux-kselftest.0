Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598323;
	b=5l+09OTAHopJFgT9+9sDHPZZBqvpwbEWNCxJQpfVrf1+Xdm4VaH48vWXpX1urrf8hCft
	 VMbKH0Oj5nKoRbF9ieewGiqPpNjSpy1jmX+MvJXxy1Cj/rHg4LCAzSy9wG/KrZEWACvRl
	 u3uAH/w+NwT1SeQ8HvhcKg7ICSERdIQrnySlBM86Z1tHFtn4Fx6bs+TYB30zbo9m2r6b0
	 vmN/pxVQcHiDo1cood5q/Q/2gJ7rp7dSUqUwBIHxM9hfrkuDKi7pGGpemw2eggR1ldOiw
	 UOmaEyXJ7GQYUTwl9d+8IpTWT5kqpzRDpIc6HkswSo9WJXBswFZAO8OCLA6hYBGTmGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
	b=iEKCFlBhqrDzxFEHau090xvqzM2uIqS502sDcl8RHOVwUdJMyghTefotNBciygXrSX1T
	 TfrghTQP5rg2b3NrQsCgw4hSEFQyyoTynASkDBl7tUwlKnqN8L9uJQcq9pVV5Ovjbz+oJ
	 nd+YWex+z+CrCfrMYq1AI6Ilu20trYJ7Sr2elz4PHWKsJ9qbDVGnFSqWz/LKMrzmlrT36
	 l5NPT4lJreis8CR2v+8jQDuGLr1tA1Rafl2bv3apt/BqzuJSSnD8+FocVMaW0uPnelkTI
	 vZPGK4+mJb4ROVrYe6DNaj2ABos7wP9RHJTwT/44EJGRBWsQgljzsD3rQxJr8Z7rYFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B33D60A6F76
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B33D60A6F76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so212951766b.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 15:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598321; x=1797203121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=HiSOSr+apCdv5DrHTLR4YJ4/x66LH9GAs5aOHtEjG632qV9XhYAWTwsGY4gcLbOng2
         /eD2LXPXEL/h3ZsFDYMR3mfuurUuQNRhgeqLYFM9RcV3VJEXgqBiwHd+C+vjDmmsFMY7
         eoSn+9ovr0y+MwNWgrWAFFRvQnMKeyTakud8ut0LATHSjbAB3UI1dsYPHzW10yqPLf55
         VWgVx/e6M1akjEpTCYzC4dXchePR8a9aFlDP9NvjCTNkPJvQNFZIhVRdysdfSSrsWafn
         PUVB4JD1RPP/Ek+jtdkzETNcH0MAJ35/ONGHsMc2kuw1ZnYdRM23pGgqYBWppE7sq9xl
         Hwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598321; x=1797203121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=ydQqs9dzMkPjVk5RQI96njxwCAs0Lai7yzE7dv6Im2c8qCoCZSxkPDYUEkjA4/lG0c
         /AVdVBO1tzBIZ1v971BzLArWBiH6Nwo1xN2X2Xfh4oNwRUXFr9NPBZ7wRyMZPEXwUmNr
         0qf5YZH7fJ63OVEvWtyEVpfEJhtszq/cj79aFLAcEvuTDcNtAeisDWKgStHgJN7UBpFa
         vx/bbfHTAR9V9+DArsUm8J3fyQU4fJKtTNcIuGrNy1NGCpw4OSbV4ysbGy8y2bfiSUV8
         GF6MCAmxlU+SyTLr4dj3K5tu80AMMRDVxisx6b2Ef/LaUcxk0iN00kxsAZyvDjavL/tC
         O0kw==
X-Forwarded-Encrypted: i=1; AL+hErEFZiibrdYuKhoZcM1yETWTRaLzxUi1kjoT/HpAPesv8UWzFnbQ7WpLT9D2mHyNeRLAbCBs3Fcn2o7rMJmkdso=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tb4Ar57BrY4QVwAc+ahqeKitO0bPeDaXuTglku0SljdZHLygT
	INiu0hW6F/OqBOB5svwCJAu+FmlzsN36lMFTk+eS9Qm/S4yZylSP4fTPhavXcXC+JA==
X-Gm-Gg: AZFdTZfapLiVGH9hw/zGRarefYQAG11Qiq8PNjqLu9aJNg3SPMa5d1UqlR8Ka1zOD5m
	cKb5zari0s1OnWwhILCsf5zcuROugm/cK/2F1A3VRw3Dt2Ur9Y7N9PVQICVmW89xqm9pl5DJAZg
	tBp2C9HBCZPRW5UsB4gX4RaRDlpWmam/KqzGQu1opOKBgTwGyKmZxO2jOyTWquXs6+K8kghUhN0
	ZCkJXqe7AHDEUdGO0NUrM5y8fjGfBl82e9N8l2riU7ae+V5q+tJCcfKVKzF05OH1MJt+WLaFrG9
	CGNVKxc5zt/uZa/QrLk1LzUpaMZYH5WBvDkZFQDUU0JnS7PtLXXDzKp1c4kCJB2C76bz1sE80CH
	U2gMyHFRIrTt4LJle7t/sn0AHPjTB6GMQb/BOd04iuBgNJdZaASwYZztvF8liKqFu7peGZwpyuM
	tkJDGWRtSESiu35j7mtqqrEUJ30X7Nm74BsFoDTkJwIG+LJdfEWBcL3QT6pxGfBT042Ij5iNJKa
	9FaRGqF6LiYgKSXGBpvpTlgRMGFpQk8khUN5pOjefovBvRRcd51qn7yc4e7F8Q+nQV6zsBb/eE5
	PxESiyIwaWKOxBx8oxxr3QluQWPchJV132a5GMznuQzrpQKjzs7JNdwW3O8j898Exu900iaVxFY
	9vXm4W8AFfy4cYHs3vK4eU78mQF4LdEqZM/3lTwHp9zFHWCYFfWhsFI0g5NQSMNMiQqoXcpCsW+
	CNBsUzIKaR9YxDiJRD1g+BpeqEGf0WjOmM2g4oHS8QCnLYXxzq5h0hDmuYuMby9rpeblJEh0flB
	mArOvCPXrFqYG+M3SoeVU6hzFzGls9x2emBMWXIBkzR5CeTvA6AvJEz4Wlbwk4qp+szp64NHlkL
	CVlHo+a/9Y66G/ICiKg/0dUFYlok3OuyZZ0lcE1XCko=
X-Received: by 2002:a17:907:2d0f:b0:c55:46d2:acfb with SMTP id a640c23a62f3a-c5546d2aeadmr194411466b.37.1796598321568;
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Mon,  7 Dec 2026 00:05:15 +0100
Message-ID: <20261206230517.631458-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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
In both the frames from the port carry what the flow expects. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index cf33fa2a6012c..c9063054b3b86 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -121,6 +121,35 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port that sends the bridge vlan untagged takes an untagged frame into
+ * its pvid. The frame reaches the bridge untagged, as the flow expects, only
+ * if the bridge itself has that pvid untagged as well.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	const struct net_device *port;
+	u16 pvid;
+
+	if (i + 1 >= stack->num_paths)
+		return false;
+
+	port = stack->path[i + 1].dev;
+	if (br_vlan_get_info_rcu(port, path->bridge.vlan_id, &vinfo))
+		return false;
+	if (!(vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED))
+		return true;
+
+	if (br_vlan_get_pvid_rcu(port, &pvid) ||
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
@@ -197,6 +226,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

