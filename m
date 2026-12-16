Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417713;
	b=LeTesKBmMcYt/oeeCCqu2R1C0ZkF7C79CtfyQKQ/g5jOjonAesKf+QpA+Fyv2fNfTySj
	 U9GLBn3ICt152o8qIv4xj7hgk4KatyCOhBz7wQDrrfw0WRAv4Qzi/rZMFxxWwSLFI5sIF
	 v3GsQ7QvxAKbJSVdBtfA0aC7VhVXDcLiVfqQNLkI/4npi/A7/CAEHlzsUlPGfgwR4jlNq
	 BGbB7zZqHDF9OHACztAnble77R2l8EjAp2V8v4PgOsej5q1nPVfQMk3y9rhjObMP6eZ5B
	 4DLx44dmwkT3MwLPmxk90Jc9pTtyezi7wQZxiDXKeTZW6r39CU64K/uCBSxOTFluNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
	b=R6VIwjzG6TgJQfk8alo9KFaSKJF+ccvEob/fSniLpDmTtWDYwyIOeTxINTk3poeJlIrm
	 y/1kIG4rfilIMVG+hrPJDUlV3Avme20kRIe1gzKS8mFElrdSPlU6xemdvp1EnKG1ppia8
	 0mMWQskyihMR6c1SHxj2YWCRm5KZ668QpHblK534jeoqDjhWDfrHIbAbIKimb3Zr5yDp+
	 UQCUuhqDJ/BtC53IfKEEIJGHRLpJLRoSKayCTQZim4EUwbtxBXDM/Obl1mwSG2H/PCk10
	 aVPnNnkJJjdNrkjwTnusLiPSsShOPWyXk+HAuc9oOc652MRbleWBR7BVHk4tQNpT+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3QJklw;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD20606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3QJklw
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d59aa5d2so12215906d6.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 02:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417711; x=1798022511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
        b=Df3QJklwASX6eSK0Imw7ShA2445gmTAY8+xHp1G0HH6yMOMfHpm4JfMEr6sdOX+E8z
         lTAcgBpnn4leA/g7tZwORvEWots4dkygH0LpuZmIJLSEHuSHbIu9/CydtGNwPfwp1TlH
         fv8JukLe6CA6zBsVO0gSqn78tTN/EC+ELgtrO8NWT2BgzCt6fHHEhxaIGmfNQp2Oi6Bx
         LoGOkpO22CfBNwHUInbNtO1LFyO1HCSc9+adqDf168IhPWr7y3Dg00LIIOtkKiMAOJMR
         Wh+RZDGfuiI+yISKbpFZSqf67huXDxOrdHzZeG/BlGdFnn+a7m5hO+pBV4siyqNGdBAj
         3TgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417711; x=1798022511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1qXjgtRNMJlJKRnZplwu0MYqoi/BeZ8jumaqJcXJm3E=;
        b=1nQVeWMUngsKfKxIlNyU0gEvYGz+22Emx2AEGMB6C9JA8SCXSw6g7lZtgtxUI8OVUV
         PabwYy38SxQrbmVQ9kf6R0yo35a3Oy5AIP4Tv7viIOA7P2OoShbfaR/b6qxP6c1H5tOt
         durR6HcqFNQH6enrd82/EiMDa+Bw6T1ymdQJN4a89VAq4deUcx514IJh5iQOjVTq/rBs
         lTL1OD+muEN3u9PZz64/5Y6xdutPMoz7ggYCcu9FYL/GjUxnnqp7ptQmAGTHaQ2YK6AM
         orQi8JWS3AqB5mton3kHkDfWLa/UJXHkvBHYlvN2DmNMtBHCDEyWiz+g+HezTzOXkpOz
         DqFw==
X-Forwarded-Encrypted: i=1; AL+hErHa5FMgoOnsi960uphVbn0BPbxz9O3cAA3ewimMNety2A6hP22PGIcOHz6/EkEtncRYNa8hyiHchWRjpzKXZAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyWF6VFD19bEsCUcXtNhlJ330XpxYwcEn1157htvq38Azlv/1N
	7l/Nh8yRwyg4MOYUFVuZb84W4wv5iT7OZmB4sjBnApPfLk6seQyhxrOr
X-Gm-Gg: AZFdTZcxg4qRioYvZYhcPwzFHHXuv2TQO0IfE/HMAjznemmrBKsPkYg2TbbDtuU/Ae2
	c3R7IAuXSHiD73yWWO3mguQXgQZfs/Qsq/g4oQmO/L59MMOxCoIy+k3DK4CXS1xSEljxxU1Oe+y
	Mx6rxvgnSg5NcMHnc4hPvv9HDUMWLvAHzKN0nrGjohXVaT+jPNkHzako4y/Z58zBX5nj0Rr/ooU
	D7r0T7DZZr4DhZpmVkn+kdcB0cMvaB9K6Yv0nfbP5ejDW67IDUlmrIYcpzbIrqNjqQsbebwtilQ
	UpjRMdEf6cr+KW5wgfm5MeA5d5lWlbybbqoRoilsWXCo/qvbdswhnXdJ67XXogIjv0VRjG4I3X8
	OvDqXPEXQNQVdddB6pUf7ntt2lny3od/VLoi9h2MgcHSBEjOqSO5fBdrlQOE3gOrhXQkEk00ISc
	9h1mRwfEEU2Ewa0uqTIeYNnKZtQ7VS76XUO1OEjePTZzRs/SU0hCzgaLSTVyqNeuL23zBUUMB/U
	AZUutN9HSl5QtMfnBfSEWfihbldkEyFp8ByCkcWhr9BII93sxukaf57/F/p9XVTc1MueCwyfuh7
	X+GrVKzqE4mKPaa57vF5Dd8UiP8y+OL2DW6VkQqIvTsYZ1RLHMRmKkmFEmUvCUEARRr63h61U6Y
	+FwW0HA==
X-Received: by 2002:a05:6214:dc2:b0:924:3f41:e317 with SMTP id 6a1803df08f44-9243f41e401mr6958766d6.20.1797417711213;
        Wed, 16 Dec 2026 02:41:51 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:50 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v8 3/3] selftests/net/openvswitch: check that a failed set keeps the features
Date: Wed, 16 Dec 2026 05:40:13 -0500
Message-ID: <20261216104013.2701388-4-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

Add a set-dp command and two tests for failed feature sets. The first
checks that a rejected set leaves features untouched and that an outdated
OVS_DP_CMD_NEW drops them. The second checks that the recirc bit also
survives a rejected set, skipping on -EOPNOTSUPP.

ovs_add_dp() now returns the add-dp status so these tests can report a
missing datapath.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Fold the feature check into ovs_dp_features_expect(), use ovs_fail()
for diagnostics and explain the ovs_add_dp() return value (Aaron Conole).

 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 157 ++++++++++++++++++
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 ++++++++
 3 files changed, 227 insertions(+)

diff --git a/tools/testing/selftests/net/openvswitch/config b/tools/testing/selftests/net/openvswitch/config
index 15685d242813..38fa1477b7cd 100644
--- a/tools/testing/selftests/net/openvswitch/config
+++ b/tools/testing/selftests/net/openvswitch/config
@@ -2,10 +2,13 @@ CONFIG_GENEVE=m
 CONFIG_INET_DIAG=y
 CONFIG_IP_SCTP=y
 CONFIG_IPV6=y
+CONFIG_NET_CLS_ACT=y
 CONFIG_NETFILTER=y
 CONFIG_NETFILTER_ADVANCED=y
 CONFIG_NET_IPGRE=m
 CONFIG_NET_IPGRE_DEMUX=m
+CONFIG_NET_SCHED=y
+CONFIG_NET_TC_SKB_EXT=y
 CONFIG_NF_CONNTRACK=m
 CONFIG_NF_CONNTRACK_OVS=y
 CONFIG_NF_CT_PROTO_SCTP=y
diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
index 21444657a040..b6dc6747e21c 100755
--- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
+++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
@@ -24,6 +24,8 @@ tests="
 	nat_connect_v4				ip4-nat-xon: Basic ipv4 tcp connection via NAT
 	nat_related_v4				ip4-nat-related: ICMP related matches work with SNAT
 	netlink_checks				ovsnl: validate netlink attrs and settings
+	dp_features				ovsdp: failed set keeps bits
+	dp_features_recirc			ovsdp: recirc bit survives
 	upcall_interfaces			ovs: test the upcall interfaces
 	tunnel_metadata				ovs: test extraction of tunnel metadata
 	drop_reason				drop: test drop reasons are emitted
@@ -115,11 +117,15 @@ ovs_sbx() {
 }
 
 ovs_add_dp () {
+	local rc
+
 	info "Adding DP/Bridge IF: sbx:$1 dp:$2 {$3, $4, $5}"
 	sbxname="$1"
 	shift
 	ovs_sbx "$sbxname" python3 $ovs_base/ovs-dpctl.py add-dp $*
+	rc=$?
 	on_exit "ovs_sbx $sbxname python3 $ovs_base/ovs-dpctl.py del-dp $1;"
+	return $rc
 }
 
 ovs_add_if () {
@@ -1409,6 +1415,157 @@ test_netlink_checks () {
 	return 0
 }
 
+ovs_dp_features_set() {
+	python3 "$ovs_base"/ovs-dpctl.py set-dp "$@"
+}
+
+ovs_fail() {
+	printf '# %s\n' "$*" >&2
+	return 1
+}
+
+ovs_dp_features_expect() {
+	local out
+
+	out=$(python3 "$ovs_base"/ovs-dpctl.py show "$1") ||
+		{ ovs_fail "could not read datapath $1"; return 1; }
+	case $out in
+	*"No DP found"*)
+		ovs_fail "the datapath $1 does not exist"
+		return 1
+		;;
+	*"features: 0x"*) ;;
+	*)
+		ovs_fail "the datapath $1 reports no features"
+		return 1
+		;;
+	esac
+	printf '%s\n' "$out" |
+		grep -q "features: 0x$(printf '%X' "$2")$" || {
+		ovs_fail "$3"
+		return 1
+	}
+}
+
+# EOPNOTSUPP is not in the base errno list and its number differs by
+# architecture, so ask python instead of hard-coding one.
+ovs_errno() {
+	local n
+
+	n=$(python3 -c "import errno; print(errno.$1)" 2>/dev/null)
+	if [ -z "$n" ]; then
+		printf '# could not read errno.%s from python\n' "$1" >&2
+		return 1
+	fi
+	printf '%s\n' "$n"
+}
+
+test_dp_features() {
+	local t="test_dp_features"
+	local dp="dpfeat0"
+
+	sbx_add "$t" || return $?
+	ovs_add_dp "$t" "$dp" ||
+	    { ovs_fail "the datapath was not created"; return 1; }
+
+	info "clear the datapath features"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the datapath features could not be cleared"; return 1; }
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "features were not cleared" || return 1
+
+	info "a set with the dispatch bit and pids is accepted"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids 1,2 ||
+	    { ovs_fail "the set with dispatch and pids failed"; return 1; }
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
+	    "the accepted set was not applied" || return 1
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the features could not be cleared"; return 1; }
+
+	info "a set with an empty per-cpu-pids is rejected"
+	einval=$(ovs_errno EINVAL) || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids "" &> /dev/null
+	rc=$?
+	[ "$rc" -eq "$einval" ] || {
+		ovs_fail "the empty per-cpu-pids set failed with $rc"
+		return 1
+	}
+
+	info "the rejected set keeps the features it had"
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the rejected set changed the features" || return 1
+
+	info "an outdated new request drops the features"
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 ||
+	    { ovs_fail "the datapath rejected the dispatch bit"; return 1; }
+	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
+		ovs_fail "the outdated add request did not run"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the outdated new request did not drop the features" || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 || {
+		ovs_fail "the datapath stopped accepting sets"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 8 \
+	    "the reset datapath took no features" || return 1
+
+	return 0
+}
+
+test_dp_features_recirc() {
+	local t="test_dp_features_recirc"
+	local dp="dpfeat1"
+
+	sbx_add "$t" || return $?
+	ovs_add_dp "$t" "$dp" ||
+	    { ovs_fail "the datapath was not created"; return 1; }
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 0 ||
+	    { ovs_fail "the datapath features could not be cleared"; return 1; }
+
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 4 &> /dev/null
+	rc=$?
+	if [ "$rc" -ne 0 ]; then
+		eopnotsupp=$(ovs_errno EOPNOTSUPP) || return 1
+		if [ "$rc" -eq "$eopnotsupp" ]; then
+			printf '# no tc skb extension, skipping recirc\n' >&2
+			ovs_exit_sig
+			return "$ksft_skip"
+		fi
+		ovs_fail "the recirc set failed with $rc"
+		return 1
+	fi
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
+	    "the accepted recirc set was not applied" || return 1
+
+	info "the rejected set keeps the recirc bit"
+	einval=$(ovs_errno EINVAL) || return 1
+	ovs_sbx "$t" ovs_dp_features_set "$dp" --features 8 \
+	    --per-cpu-pids "" &> /dev/null
+	rc=$?
+	[ "$rc" -eq "$einval" ] || {
+		ovs_fail "the rejected set failed with $rc"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 4 \
+	    "the rejected set dropped the recirc bit" || return 1
+
+	info "an outdated new request drops the features"
+	ovs_sbx "$t" python3 "$ovs_base"/ovs-dpctl.py add-dp "$dp" -V 1:0 || {
+		ovs_fail "the outdated add request did not run"
+		return 1
+	}
+	ovs_sbx "$t" ovs_dp_features_expect "$dp" 0 \
+	    "the outdated new request did not drop the features" || return 1
+
+	return 0
+}
+
 test_upcall_interfaces() {
 	sbx_add "test_upcall_interfaces" || return 1
 
diff --git a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
index 1615843c225e..338bc1c53553 100644
--- a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
+++ b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
@@ -2301,6 +2301,25 @@ class OvsDatapath(GenericNetlinkSocket):
 
         return reply
 
+    def set(self, dpname, ifindex=0, features=None, per_cpu_pids=None):
+        """ Send OVS_DP_CMD_SET for a datapath. """
+        msg = OvsDatapath.dp_cmd_msg()
+        msg["cmd"] = OVS_DP_CMD_SET
+        msg["version"] = OVS_DATAPATH_VERSION
+        msg["reserved"] = 0
+        msg["dpifindex"] = ifindex
+        msg["attrs"].append(["OVS_DP_ATTR_NAME", dpname])
+        if features is not None:
+            msg["attrs"].append(["OVS_DP_ATTR_USER_FEATURES", features])
+        if per_cpu_pids is not None:
+            msg["attrs"].append(["OVS_DP_ATTR_PER_CPU_PIDS", per_cpu_pids])
+
+        reply = self.nlm_request(
+            msg, msg_type=self.prid, msg_flags=NLM_F_REQUEST | NLM_F_ACK
+        )
+
+        return reply[0]
+
     def create(
         self, dpname, shouldUpcall=False, versionStr=None, p=OvsPacket()
     ):
@@ -2961,6 +2980,26 @@ def main(argv):
     deldpcmd = subparsers.add_parser("del-dp")
     deldpcmd.add_argument("deldp", help="Datapath Name")
 
+    setdpcmd = subparsers.add_parser("set-dp")
+    setdpcmd.add_argument("setdp", help="Datapath Name")
+    setdpcmd.add_argument(
+        "-f",
+        "--features",
+        type=lambda x: int(x, 0),
+        default=None,
+        help="Datapath user features, defaults to the current value",
+    )
+    setdpcmd.add_argument(
+        "-p",
+        "--per-cpu-pids",
+        type=str,
+        default=None,
+        help=(
+            "Comma separated upcall pids; an empty string sends an empty "
+            "attribute"
+        ),
+    )
+
     addifcmd = subparsers.add_parser("add-if")
     addifcmd.add_argument("dpname", help="Datapath Name")
     addifcmd.add_argument("addif", help="Interface name for adding")
@@ -3057,6 +3096,34 @@ def main(argv):
             ovspk.upcall_handler(ovsflow)
     elif hasattr(args, "deldp"):
         ovsdp.destroy(args.deldp)
+    elif hasattr(args, "setdp"):
+        rep = ovsdp.info(args.setdp, 0)
+        if rep is None:
+            print(f"DP '{args.setdp}' not found.")
+            return 1
+        pids = None
+        if args.per_cpu_pids is not None:
+            try:
+                pids = [int(x) for x in args.per_cpu_pids.split(",")
+                        if x != ""]
+            except ValueError:
+                print(f"invalid per-cpu-pids: {args.per_cpu_pids}")
+                return 1
+        features = args.features
+        if features is None:
+            features = rep.get_attr("OVS_DP_ATTR_USER_FEATURES")
+            if features is None:
+                print(f"DP '{args.setdp}' does not report its features")
+                return 1
+        try:
+            ovsdp.set(args.setdp, rep["dpifindex"], features, pids)
+        except NetlinkError as ne:
+            # args is (code, message) for the errors pyroute2 raises; anything
+            # else is still worth printing rather than raising IndexError here.
+            msg = ne.args[1] if len(ne.args) > 1 else str(ne)
+            print(f"set failed: {msg}")
+            return ne.code if ne.code > 0 else 1
+        print(f"DP '{args.setdp}' updated")
     elif hasattr(args, "addif"):
         rep = ovsdp.info(args.dpname, 0)
         if rep is None:
-- 
2.56.1

