Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809032;
	b=PGKBOa6HitpORYK+86BHohk9QLZnAmvzPpiX1K45VDXm4MIt0qbaIzDcrhSsHaUwp2MD
	 r3qJX5MWcXNomH6wW1EnMYZ9xnkW6Iq4HTw6fBdQbKbhEYLxe6n2e+x6zAtWob55yswH5
	 VqE2wGpL6iZHHog92FwzEE+55R6KspxwYO7Hp+FdEu5aR6hNcZzdK+hLgtFxkLmGli+ey
	 XJS66y5WxuxgSysbHIlO1zbLJAtNLMMCGRYqP/tRIfOf5bZ2P//dh4C49QVRx28fEMmsP
	 P66IWaXFRxTPWIKnB1v7c1CPU18roQ2wXAeaAA5+H+dP6mwN8YxcHgthc66FLQkQWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809032;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=NFhPx6NcxROktP+Ohwjk/hJCPjz9VLtKb9LnTtvHk3A=;
	b=mFc6k1Xm1bHqAc/YecAl08edvHpBv+g8KNDNQTARwJ/cuHW28fGWMSW6ukQ024yWqttr
	 T1Zo6WxEoI9g84mr4qtItahm8BkAuBGtsEvhk9Ue3Aui3D+hQdAZKdLt2XxsW5UvZuCnO
	 LOQ8UM5UGm1ckdulK3wx9amD4JmqV1WGAMoLZxvUJzRSdoUL7TKMErRmEQw61aQG3S9Ch
	 A72RHJPZQg2L2yuMD9W0WLQtWh/wKv3ULVp62PyQJB27Mb71R6XUym1OWBJ9v7xrRoT29
	 Ee1ho+C3H431qCMVv2l8jxze6OtOAOOclCJthOOOhuLUGeoaNtYevaBH7l2C51+/xxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uCeIItK8;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A44606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uCeIItK8
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gqlUT9YVowbSbeBt9MaEjUNbNtN/bM44IaxzEUxaVY0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796809029; v=1; x=1797413829;
 b=uCeIItK8dU1fgjkrDvyCAWvU9iZv5ZKTUmH5F0Ic61PcIBagBaWaj1ouENxSCB6CJX7fOumh
 q7zRUVFStir8iaos94EqkDyVc8S315Orf6Zpu6emBEju6Atz3IkGMjnXc5Dj1EmU5zBbJ+5JYZo
 4X4J8ggaxVUMeDOxf7WSKqks=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 96b97669029bc932;
	Wed, 09 Dec 2026 09:37:09 +0000
X-Mizu-Trace-ID: 96b97669029bc932
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:36:01 +0800
Subject: [PATCH net-next RFC 2/2] selftests: net: add SRv6 OAM psample test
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
Message-Id: <20261209-seg6_oam-v1-2-90b99b311215@kylinos.cn>
References: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
In-Reply-To: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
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

From: Hangbin Liu <liuhangbin@kylinos.cn>

Send an IPv6 Echo Request through an inline SRv6 policy with two End
SIDs and set the OAM flag on egress. Subscribe to psample in the
router namespace and verify the ingress interface, timestamp, and
SRH before each End action.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 tools/testing/selftests/net/.gitignore          |   1 +
 tools/testing/selftests/net/Makefile            |   2 +
 tools/testing/selftests/net/config              |   2 +-
 tools/testing/selftests/net/srv6_oam_listener.c | 278 ++++++++++++++++++++++++
 tools/testing/selftests/net/srv6_oam_test.sh    | 134 ++++++++++++
 5 files changed, 416 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index 83d68e2dd4ac..d8543592a39f 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -45,6 +45,7 @@ so_incoming_cpu
 so_netns_cookie
 so_reserve_mem
 so_rcv_listener
+srv6_oam_listener
 stress_reuseport_listen
 tap
 tcp_fastopen_backup_key
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 4409ecaf0b5f..c51e5fbf5ab8 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -108,6 +108,7 @@ TEST_PROGS := \
 	srv6_hencap_red_l3vpn_test.sh \
 	srv6_hl2encap_red_l2vpn_test.sh \
 	srv6_iptunnel_cache.sh \
+	srv6_oam_test.sh \
 	stress_reuseport_listen.sh \
 	tcp_ecmp_failover.sh \
 	tcp_fastopen_backup_key.sh \
@@ -173,6 +174,7 @@ TEST_GEN_FILES := \
 	so_netns_cookie \
 	so_rcv_listener \
 	socket \
+	srv6_oam_listener \
 	stress_reuseport_listen \
 	tcp_fastopen_backup_key \
 	tcp_inq \
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index dab62cdfa27b..28e13c1a5760 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -127,7 +127,7 @@ CONFIG_NFT_NAT=m
 CONFIG_NUMA=y
 CONFIG_OPENVSWITCH=m
 CONFIG_PAGE_POOL_STATS=y
-CONFIG_PSAMPLE=m
+CONFIG_PSAMPLE=y
 CONFIG_RPS=y
 CONFIG_SYNC_FILE=y
 CONFIG_SYN_COOKIES=y
diff --git a/tools/testing/selftests/net/srv6_oam_listener.c b/tools/testing/selftests/net/srv6_oam_listener.c
new file mode 100644
index 000000000000..b972543e0858
--- /dev/null
+++ b/tools/testing/selftests/net/srv6_oam_listener.c
@@ -0,0 +1,278 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <arpa/inet.h>
+#include <errno.h>
+#include <inttypes.h>
+#include <linux/genetlink.h>
+#include <linux/psample.h>
+#include <linux/seg6.h>
+#include <net/if.h>
+#include <netinet/icmp6.h>
+#include <netinet/ip6.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/time.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "../kselftest.h"
+
+#define NETLINK_BUFFER_SIZE 65536
+#define NSEC_PER_MSEC 1000000
+#define MSEC_PER_SEC 1000
+
+static void print_timestamp(uint64_t stamp)
+{
+	uint64_t millis = stamp / NSEC_PER_MSEC;
+	time_t seconds = millis / MSEC_PER_SEC;
+	char utc[sizeof("YYYY-MM-DDTHH:MM:SS")];
+	struct tm tm;
+
+	printf("timestamp=%" PRIu64 " ms", millis);
+	if ((uint64_t)seconds == millis / MSEC_PER_SEC &&
+	    gmtime_r(&seconds, &tm) &&
+	    strftime(utc, sizeof(utc), "%Y-%m-%dT%H:%M:%S", &tm))
+		printf(" utc=%s.%03" PRIu64 "Z", utc, millis % MSEC_PER_SEC);
+}
+
+static const void *attr_data(const struct nlattr *attr)
+{
+	return (const char *)attr + NLA_HDRLEN;
+}
+
+static unsigned int attr_len(const struct nlattr *attr)
+{
+	return attr->nla_len - NLA_HDRLEN;
+}
+
+static const struct nlattr *next_attr(const void **data, int *len)
+{
+	const struct nlattr *attr = *data;
+	int step;
+
+	if (*len < NLA_HDRLEN || attr->nla_len < NLA_HDRLEN)
+		return NULL;
+	step = NLA_ALIGN(attr->nla_len);
+	if (step > *len)
+		return NULL;
+	*data = (const char *)*data + step;
+	*len -= step;
+	return attr;
+}
+
+static void parse_attrs(const void *data, int len,
+			const struct nlattr **attrs, unsigned int max)
+{
+	const struct nlattr *attr;
+
+	while ((attr = next_attr(&data, &len))) {
+		unsigned int type = attr->nla_type & NLA_TYPE_MASK;
+
+		if (type <= max)
+			attrs[type] = attr;
+	}
+}
+
+static int subscribe(int fd, struct nlmsghdr *reply, size_t size)
+{
+	struct {
+		struct nlmsghdr nlh;
+		struct genlmsghdr genl;
+		struct nlattr attr;
+		char name[NLA_ALIGN(sizeof(PSAMPLE_GENL_NAME))];
+	} request = {
+		.nlh = {
+			.nlmsg_len = sizeof(request),
+			.nlmsg_type = GENL_ID_CTRL,
+			.nlmsg_flags = NLM_F_REQUEST,
+			.nlmsg_seq = 1,
+		},
+		.genl = { .cmd = CTRL_CMD_GETFAMILY, .version = 1 },
+		.attr = {
+			.nla_len = NLA_HDRLEN + sizeof(PSAMPLE_GENL_NAME),
+			.nla_type = CTRL_ATTR_FAMILY_NAME,
+		},
+		.name = PSAMPLE_GENL_NAME,
+	};
+
+	const struct sockaddr_nl kernel = { .nl_family = AF_NETLINK };
+	const struct nlattr *attrs[CTRL_ATTR_MAX + 1] = {};
+	const struct nlattr *group;
+	const void *groups;
+	uint16_t family;
+	int len;
+
+	if (sendto(fd, &request, sizeof(request), 0,
+		   (const struct sockaddr *)&kernel, sizeof(kernel)) < 0)
+		return -errno;
+
+	len = recv(fd, reply, size, 0);
+	if (len < 0)
+		return -errno;
+	if (!NLMSG_OK(reply, len))
+		return -EPROTO;
+
+	if (reply->nlmsg_type == NLMSG_ERROR &&
+	    reply->nlmsg_len >= NLMSG_LENGTH(sizeof(struct nlmsgerr))) {
+		const struct nlmsgerr *err = NLMSG_DATA(reply);
+
+		return err->error ?: -EPROTO;
+	}
+
+	if (reply->nlmsg_type != GENL_ID_CTRL ||
+	    reply->nlmsg_len < NLMSG_HDRLEN + GENL_HDRLEN)
+		return -EPROTO;
+
+	parse_attrs((char *)NLMSG_DATA(reply) + GENL_HDRLEN,
+		    reply->nlmsg_len - NLMSG_HDRLEN - GENL_HDRLEN,
+		    attrs, CTRL_ATTR_MAX);
+
+	if (!attrs[CTRL_ATTR_FAMILY_ID] || !attrs[CTRL_ATTR_MCAST_GROUPS])
+		return -EPROTO;
+
+	memcpy(&family, attr_data(attrs[CTRL_ATTR_FAMILY_ID]), sizeof(family));
+	groups = attr_data(attrs[CTRL_ATTR_MCAST_GROUPS]);
+	len = attr_len(attrs[CTRL_ATTR_MCAST_GROUPS]);
+
+	while ((group = next_attr(&groups, &len))) {
+		const struct nlattr *entry[CTRL_ATTR_MCAST_GRP_MAX + 1] = {};
+		const struct nlattr *name, *id;
+
+		parse_attrs(attr_data(group), attr_len(group), entry,
+			    CTRL_ATTR_MCAST_GRP_MAX);
+
+		name = entry[CTRL_ATTR_MCAST_GRP_NAME];
+		id = entry[CTRL_ATTR_MCAST_GRP_ID];
+
+		if (!name || attr_len(name) != sizeof(PSAMPLE_NL_MCGRP_SAMPLE_NAME) ||
+		    memcmp(attr_data(name), PSAMPLE_NL_MCGRP_SAMPLE_NAME,
+			   sizeof(PSAMPLE_NL_MCGRP_SAMPLE_NAME)))
+			continue;
+
+		if (!id || attr_len(id) != sizeof(uint32_t))
+			return -EPROTO;
+
+		if (setsockopt(fd, SOL_NETLINK, NETLINK_ADD_MEMBERSHIP,
+			       attr_data(id), attr_len(id)))
+			return -errno;
+
+		return family;
+	}
+
+	return -EPROTO;
+}
+
+static bool check_sample(const struct nlmsghdr *nlh, unsigned int sample)
+{
+	const struct nlattr *attrs[PSAMPLE_ATTR_TIMESTAMP + 1] = {};
+	char src[INET6_ADDRSTRLEN], dst[INET6_ADDRSTRLEN];
+	static const char * const expected_sids[] = {
+		"cafe::2", "fc00::2", "fc00::1",
+	};
+	const struct icmp6_hdr *icmp6;
+	const struct ipv6_sr_hdr *srh;
+	const struct nlattr *data;
+	const struct ip6_hdr *ip6;
+	unsigned int srh_len, i;
+	uint16_t ingress;
+	uint64_t stamp;
+	bool ok;
+
+	parse_attrs((const char *)NLMSG_DATA(nlh) + GENL_HDRLEN,
+		    nlh->nlmsg_len - NLMSG_HDRLEN - GENL_HDRLEN,
+		    attrs, PSAMPLE_ATTR_TIMESTAMP);
+
+	data = attrs[PSAMPLE_ATTR_DATA];
+	if (!attrs[PSAMPLE_ATTR_IIFINDEX] || !attrs[PSAMPLE_ATTR_TIMESTAMP] ||
+	    !data || attr_len(data) < sizeof(*ip6) + sizeof(*srh))
+		return false;
+
+	memcpy(&ingress, attr_data(attrs[PSAMPLE_ATTR_IIFINDEX]), sizeof(ingress));
+	memcpy(&stamp, attr_data(attrs[PSAMPLE_ATTR_TIMESTAMP]), sizeof(stamp));
+
+	ip6 = attr_data(data);
+	srh = (const void *)(ip6 + 1);
+	srh_len = (srh->hdrlen + 1) * 8;
+	if (ip6->ip6_vfc >> 4 != 6 || ip6->ip6_nxt != IPPROTO_ROUTING ||
+	    srh->type != 4 || sizeof(*ip6) + srh_len + sizeof(*icmp6) > attr_len(data) ||
+	    sizeof(*srh) + (srh->first_segment + 1) * sizeof(struct in6_addr) > srh_len)
+		return false;
+
+	icmp6 = (const void *)((const char *)srh + srh_len);
+	inet_ntop(AF_INET6, &ip6->ip6_src, src, sizeof(src));
+	inet_ntop(AF_INET6, &ip6->ip6_dst, dst, sizeof(dst));
+
+	printf("in_ifindex=%u ", ingress);
+	print_timestamp(stamp);
+	printf(" src=%s dst=%s\n", src, dst);
+
+	printf("  SRH next_header=%u hdrlen=%u type=%u segments_left=%u last_entry=%u flags=0x%02x tag=%u\n",
+	       srh->nexthdr, srh->hdrlen, srh->type, srh->segments_left,
+	       srh->first_segment, srh->flags, ntohs(srh->tag));
+
+	ok = stamp && !strcmp(src, "fd00::1") &&
+	     !strcmp(dst, expected_sids[sample]) &&
+	     srh->nexthdr == IPPROTO_ICMPV6 &&
+	     icmp6->icmp6_type == ICMP6_ECHO_REQUEST &&
+	     srh->segments_left == sample && (srh->flags & SR6_FLAG1_OAM) &&
+	     srh->first_segment == 2;
+
+	for (i = 0; i <= srh->first_segment; i++) {
+		char sid[INET6_ADDRSTRLEN];
+
+		inet_ntop(AF_INET6, &srh->segments[i], sid, sizeof(sid));
+		printf("    SID[%u]=%s\n", i, sid);
+		if (i < 3 && strcmp(sid, expected_sids[i]))
+			ok = false;
+	}
+
+	return ok;
+}
+
+int main(int argc, char **argv)
+{
+	const struct timeval timeout = { .tv_sec = 5 };
+	union {
+		struct nlmsghdr nlh;
+		char data[NETLINK_BUFFER_SIZE];
+	} buf;
+	unsigned int remaining = 2;
+	int fd, family;
+
+	fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_GENERIC);
+	if (fd < 0 || setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO,
+				 &timeout, sizeof(timeout)))
+		ksft_exit_fail_msg("Cannot open psample socket: %s\n", strerror(errno));
+
+	family = subscribe(fd, &buf.nlh, sizeof(buf));
+	if (family == -ENOENT)
+		ksft_exit_skip("psample family unavailable\n");
+	if (family < 0)
+		ksft_exit_fail_msg("Cannot subscribe to psample: %s\n", strerror(-family));
+
+	printf("Ready\n");
+	fflush(stdout);
+	while (remaining) {
+		const struct nlmsghdr *nlh = &buf.nlh;
+		int len = recv(fd, buf.data, sizeof(buf), 0);
+
+		if (len < 0)
+			ksft_exit_fail_msg("Receiving psample: %s\n", strerror(errno));
+
+		for (; remaining && NLMSG_OK(nlh, len); nlh = NLMSG_NEXT(nlh, len)) {
+			const struct genlmsghdr *genl = NLMSG_DATA(nlh);
+
+			if (nlh->nlmsg_type != family ||
+			    nlh->nlmsg_len < NLMSG_HDRLEN + GENL_HDRLEN ||
+			    genl->cmd != PSAMPLE_CMD_SAMPLE)
+				continue;
+
+			if (!check_sample(nlh, remaining))
+				ksft_exit_fail_msg("Unexpected SRv6 OAM sample\n");
+			remaining--;
+		}
+	}
+
+	close(fd);
+	return KSFT_PASS;
+}
diff --git a/tools/testing/selftests/net/srv6_oam_test.sh b/tools/testing/selftests/net/srv6_oam_test.sh
new file mode 100755
index 000000000000..d7ddf3b6ff9c
--- /dev/null
+++ b/tools/testing/selftests/net/srv6_oam_test.sh
@@ -0,0 +1,134 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# This test checks that an SRv6 endpoint mirrors a packet with the OAM
+# flag set to a psample listener before executing its local SID behavior.
+#
+# Network topology
+# ================
+#
+# +------------------------+                 +------------------------+
+# |           hs           |                 |           rt           |
+# |                        |                 |                        |
+# | veth-hs (fd00::1/64)   +-----------------+ veth-rt (fd00::2/64)  |
+# | egress: set O-flag     |                 | seg6_oam=1 on veth-rt  |
+# |                        |                 | psample listener       |
+# +------------------------+                 +------------------------+
+#
+# Routes and OAM marking
+# ======================
+#
+# hs sends one ICMPv6 Echo Request to cafe::2 using this inline policy:
+#
+#   cafe::2/128 encap seg6 oam mode inline segs fc00::1,fc00::2
+#       via fd00::2 dev veth-hs
+#
+# Inline insertion makes the original destination the final SID. The
+# O-flag is set via ip link command.
+#
+# rt installs two seg6local routes on veth-rt:
+#
+#   fc00::1/128 encap seg6local action End
+#   fc00::2/128 encap seg6local action End
+#
+# Expected samples
+# ================
+#
+# The listener subscribes to psample in rt before hs sends the request.
+# It expects two samples, one before each End action:
+#
+#   Current destination   Segments Left
+#   fc00::1               2
+#   fc00::2               1
+#
+# Both samples must contain the Echo Request from fd00::1, the ingress
+# ifindex of veth-rt, a timestamp, and the same SRH SID list. The listener
+# prints the SIDs in wire order: cafe::2, fc00::2, fc00::1.
+#
+# The test checks sample delivery. cafe::2 is used only as the probe
+# destination, so an Echo Reply is optional.
+
+test_dir=$(dirname "$(readlink -f "$0")")
+source "$test_dir/lib.sh"
+
+for cmd in ip ping; do
+	if ! command -v "$cmd" >/dev/null; then
+		echo "SKIP: $cmd is required"
+		exit "$ksft_skip"
+	fi
+done
+
+if ! ip route help 2>&1 | grep -qo " oam "; then
+	echo "SKIP: iproute2 SRv6 OAM support is required"
+	exit "$ksft_skip"
+fi
+
+if [[ $EUID -ne 0 || ! -e /proc/sys/net/ipv6/conf/all/seg6_oam ]]; then
+	echo "SKIP: root and SRv6 OAM support are required"
+	exit "$ksft_skip"
+fi
+
+LOG_FILE=$(mktemp /tmp/srv6_oam.XXXXXX)
+listener=
+
+listener_ready()
+{
+	grep -qx Ready "$LOG_FILE" || ! kill -0 "$listener" 2>/dev/null
+}
+
+cleanup()
+{
+	if [ -n "$listener" ]; then
+		kill "$listener" 2>/dev/null || true
+		wait "$listener" 2>/dev/null || true
+	fi
+	rm -f "$LOG_FILE"
+	cleanup_all_ns
+}
+trap cleanup EXIT
+
+set -e
+setup_ns hs rt
+# shellcheck disable=SC2154 # variables assigned by setup_ns
+ip -n "$hs" link add veth-hs type veth peer name veth-rt netns "$rt"
+ip -n "$hs" link set veth-hs up
+ip -n "$rt" link set veth-rt up
+ip -n "$hs" -6 addr add fd00::1/64 dev veth-hs nodad
+ip -n "$rt" -6 addr add fd00::2/64 dev veth-rt nodad
+ip -n "$rt" -6 addr add cafe::2/64 dev lo nodad
+
+ip -n "$hs" -6 route add fc00::/64 via fd00::2 dev veth-hs
+# Set the oam(O-flag) with inline insertion.
+ip -n "$hs" -6 route add cafe::2/128 encap seg6 oam mode inline \
+	segs fc00::1,fc00::2 via fd00::2 dev veth-hs
+
+ip netns exec "$rt" sysctl -qw net.ipv6.conf.all.forwarding=1
+ip -n "$rt" -6 route add fc00::1/128 encap seg6local action End dev veth-rt
+ip -n "$rt" -6 route add fc00::2/128 encap seg6local action End dev veth-rt
+ip netns exec "$rt" sysctl -qw net.ipv6.conf.veth-rt.seg6_oam=1
+
+ip netns exec "$rt" "$test_dir/srv6_oam_listener" > "$LOG_FILE" &
+listener=$!
+
+if ! slowwait 3 listener_ready; then
+	echo "FAIL: psample listener did not become ready"
+	exit "$ksft_fail"
+fi
+
+# cafe::2 is only a destination for the probe. Ping exits with status 1
+# when there is no echo reply. The listener determines the test result.
+ip netns exec "$hs" ping -6 -n -c 1 -W 1 -I fd00::1 cafe::2 &> /dev/null || true
+
+wait "$listener"
+listener=
+
+cat "$LOG_FILE"
+
+if grep -q "src=fd00::1 dst=fc00::1" "$LOG_FILE" &&
+	grep -q "src=fd00::1 dst=fc00::2" "$LOG_FILE"; then
+	echo "PASS: received psample messages for both End SIDs"
+	exit "$ksft_pass"
+else
+	echo "FAIL: received psample messages for both End SIDs"
+	exit "$ksft_fail"
+fi

-- 
2.56.0

