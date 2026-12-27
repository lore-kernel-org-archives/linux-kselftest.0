Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346500;
	b=KYMtOkobCiqqrM/mrHztO8vUouM+Mm8oW2EEB6iqfHnM5pcVr+HUhuNdSJ+bB59doM49
	 hbkgQXEhwmBgWsjLCUQhgmpZfNoOdZYafXuj/3wDkUBBTpc4ajRr4yeFp2gab79Ui/Mjy
	 VCoq/NtPp0S0ssGxandLHiqm/IR/a60+ybwD9oqdyx/pQQMBvaealDaTB+u0P6EhA/S6e
	 Ys3o6miClYCdlP0fma6vWV8oGEdrvZWaIh74aae2HBO0zOW2MMKr4bSw2fampVLKjtlmE
	 hpjc0SSGEku8SRPzMQYMvGOfBcMatoTUk38bZqPjKoGxr4+jNvG+E4dYL1rxSnHz2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=daaxyfSyoRChm/LH/YozLBtTQqkMkVsMKl4OI5s6Ips=;
	b=f/V0eyVnObkGTni4wYTEYuTW6P51eQ55EArNmdf3Us3G7/sSrBrhxxcA5QnKh43AwG00
	 Ze6ENeFqPXQkfVQdHuKGg+gfCrh34cXJUHM7otwOuB6aSwMvDBHt4PYoTc4TenZqUgVst
	 SwJYt6ck4jUpJj0HC9mGFBc86KAvbAeVDeWgGucuElHeFqnPZHN5irWjYa41tXzNxHHP2
	 eYZIZxQ32EEpwR2dBjC4KTvJrctJRayVvoDDeVJ4H+bidqR3yk1NAud/ESUJJz6207gK5
	 ekAhRMyeXR/psXYyZh1yJUMyIGQ1gJiH8jurJChfHDQsCExcbPxcAAIzRxxEAN+6uiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4zT8nc5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F1F606A31F
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 04:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4zT8nc5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7376471eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 20:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346499; x=1798951299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daaxyfSyoRChm/LH/YozLBtTQqkMkVsMKl4OI5s6Ips=;
        b=L4zT8nc5WgDDhTQNRWogh49HvCBigPRe7LbJaqL7cbHvZuSyXyYB8a+XpyITYXkcGe
         0u9SKmywvIUHEGxhUwkCk0RLGY+i5OzTfU5vpKsybjKmuOpAhq+glN5WU6G1kpt533OO
         NAJ2BDZCpxk/oa89DikSZdXIIznW0q2cWq2QmIWoI3ZJCH6UdzcR3EPwvayb1l2zgcGN
         NPqBrEhKHuaZL0KpUkxEJ2sjLvRPQU2h6xpx8V3T3aBiLunpZlPYBPY4Lolip5b/w+oi
         Z6wwx+LKznEee7DhHCLSkkvvU7LbAfzzMQIwcz48X0ucoJEh/LPvte4XD4tkDnwRqLaT
         85KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346499; x=1798951299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daaxyfSyoRChm/LH/YozLBtTQqkMkVsMKl4OI5s6Ips=;
        b=WjlHt8A9GDQbqcxrelv52YBUDBGD8GhAaxD3wARFctK4UKUVzGle+e3TvlUDr3bHBq
         HOWQvPieel/QqU+maYxCzE8B5O8pwrUgjyhEjLqAq91J+JFOJq5Zc+T71d3m0AUzMhCm
         q0icpYLTtocEWPDQrVv10fHoVNx52G070eqZppk+rDYlRPGr1DADY5S6DM0lQ8zmrnFo
         1xBNbGHDK/04zLWL+DFzWwR/CSvPIQIroKo6Yb39yF078LOhvLjTLnS4Md/ByCeH8BZE
         9sI0FNaJ/aVB9KAuhyThIkaFkYGUVKIamSirenUQiZgkBRYCf76gwnU8Z2ofQ6EA0drV
         GrjQ==
X-Forwarded-Encrypted: i=1; AL+hErE4wm5MJH2zRVRzJCTW7tgKHX/B28uA5CTfdpuZ0i+B7hAXlDNnxwJ4J817PwI0v5yBKY4tbyIaXWJ9XHwTsoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn4rnGSPBwybBpY+K7PEJLJpgnz4t2cX1J176HkiSGEb0mInGj
	7qn288ps5eSn3Lugna3P7ftt2+TQrAwF6G3ulrerO6Q4T71Ty9nKmXXi
X-Gm-Gg: AZFdTZc8swTGBzz8OlEfPU1tvkczoeCWPmFWL+z7q7xfj2DebyzCxGfcE5Ss1HmfQ+g
	jx/6lorUKPWVNYjzPPRJHITF059z3l8M9jTvZxWcWHMyBtvOsExjbWYK1O1eVD93czr4Q+QQrS5
	+9njnal7Sks5DvGY+g2YdUdf7n4Pl1ZqspPe+/YQHsjyx1XF0Z9lUF//zc1k4SGD4GEZOv1g0wx
	M0DoWZWeEnromR2IVhKzfHsKVSciV2bBEBKFhNIDg10eyHOirVV4bLR32e2jNuG8pvQkaKuhVps
	aghC0YZ3qZepbw3Ok5s6SFWl4QofMuZpHMb7K4zg6ZimgvH72qqIr01EYdV39arFU8FR+ti2hTH
	otw4AfHErurNS6hcgZTKsbFqn1MBg7C7gHMJyH5BcAGyUAebHugicwnyOvOpI/qnxg8V4jRStw+
	sESmlQ4tCYrFgXIsTwOEnhvf+RAWv3pUY+97V43pBYnlQ6/cQpKKJhsJ72FKU03l++1Spjjz4f7
	JueoRjSk6fqyvHaUibfe4XS5R7yfFwCz9MBYxZ5r6Y/Wc6aymCEhpxOT/wYCm0c3iLsYZ9uLmRc
	1Tb2O4bh5RI9QJflJ6Ye8mqhb4GAPXcTPLXYaoL/mD8bNfuynxuBwD22acHVFs36mjy0kVmog8x
	ZdqYtYeUz7/467xSAQOoQ
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr24011297eec.19.1798346498634;
        Sat, 26 Dec 2026 20:41:38 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:63a0:78::c:3b1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm23078384eec.9.2026.12.26.20.41.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 20:41:38 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: xuanqiang.luo@linux.dev,
	victor@mojatatu.com,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v3 2/2] selftests: net: add CBS link change notifier test
Date: Sun, 27 Dec 2026 12:41:16 +0800
Message-ID: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798346362.git.zhiqizhangg@gmail.com>
References: <cover.1798346362.git.zhiqizhangg@gmail.com>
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

Add a CBS regression test that creates two software CBS qdiscs below
a prio root on a TAP device, changes the advertised link speed, and
measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.

Compare the notified rates against the rates after reapplying the same
CBS parameters, which refreshes the cached port rate through the normal
change path. Check that both refreshed rates are within 20% of the
50 Mbit/s idleslope, so a link speed change that never took effect
cannot make the comparison pass at the old rate. Keep an unrelated CBS
instance on a second TAP device to verify that notifier traversal skips
other devices without changing their cached speed.

Register the standalone binary in TEST_GEN_PROGS so kselftest runs it.
Skip only when prerequisites are missing. Probe qdisc availability
through rtnetlink to distinguish missing kernel support from a failed
test command; runtime errors and timeouts fail the test.

This covers the bug fixed by the previous patch, where only the newest
CBS instance attached to a device was refreshed on link changes.

Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/cbs_notifier.c | 518 +++++++++++++++++++++
 tools/testing/selftests/net/config         |   1 +
 4 files changed, 522 insertions(+)
 create mode 100644 tools/testing/selftests/net/cbs_notifier.c

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index dfba4e1332..de6d9a0603 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -3,6 +3,7 @@ bind_bhash
 bind_timewait
 bind_wildcard
 busy_poller
+cbs_notifier
 cmsg_sender
 epoll_busy_poll
 fin_ack_lat
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8..9c43a631fe 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -190,6 +190,7 @@ TEST_GEN_FILES := \
 TEST_GEN_PROGS := \
 	bind_timewait \
 	bind_wildcard \
+	cbs_notifier \
 	epoll_busy_poll \
 	getsockopt_iter \
 	icmp_rfc4884 \
@@ -263,6 +264,7 @@ $(OUTPUT)/reuseport_bpf_numa: LDLIBS += -lnuma
 $(OUTPUT)/tcp_mmap: LDLIBS += -lpthread -lcrypto
 $(OUTPUT)/tcp_inq: LDLIBS += -lpthread
 $(OUTPUT)/bind_bhash: LDLIBS += -lpthread
+$(OUTPUT)/cbs_notifier: LDLIBS += -pthread
 $(OUTPUT)/io_uring_zerocopy_tx: CFLAGS += -I../../../include/
 
 include bpf.mk
diff --git a/tools/testing/selftests/net/cbs_notifier.c b/tools/testing/selftests/net/cbs_notifier.c
new file mode 100644
index 0000000000..4987765a93
--- /dev/null
+++ b/tools/testing/selftests/net/cbs_notifier.c
@@ -0,0 +1,518 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Standalone CBS notifier regression test. Run as root. */
+#define _GNU_SOURCE
+#include <arpa/inet.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <linux/if_tun.h>
+#include <linux/pkt_sched.h>
+#include <linux/rtnetlink.h>
+#include <net/if.h>
+#include <netpacket/packet.h>
+#include <poll.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/socket.h>
+#include <sys/utsname.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kselftest.h"
+
+#define DEV "cbstest0"
+#define CONTROL_DEV "cbscontrol0"
+#define COUNT 200
+#define SIZE 1500
+#define CMD(...) run((char *const[]){__VA_ARGS__, NULL})
+
+static void fail(const char *what)
+{
+	perror(what);
+	exit(KSFT_FAIL);
+}
+
+static bool have_command(const char *name)
+{
+	const char *env_path = getenv("PATH");
+	char *path, *saved, *dir;
+	bool found = false;
+
+	if (!env_path)
+		env_path = "/sbin:/usr/sbin:/bin:/usr/bin";
+
+	path = strdup(env_path);
+	if (!path)
+		fail("strdup");
+
+	for (dir = strtok_r(path, ":", &saved); dir;
+	     dir = strtok_r(NULL, ":", &saved)) {
+		char full[PATH_MAX];
+
+		snprintf(full, sizeof(full), "%s/%s", dir, name);
+		if (!access(full, X_OK)) {
+			found = true;
+			break;
+		}
+	}
+
+	free(path);
+	return found;
+}
+
+static void run(char *const argv[])
+{
+	pid_t pid = fork();
+	int status;
+
+	if (pid < 0)
+		fail("fork");
+	if (!pid) {
+		execvp(argv[0], argv);
+		fail(argv[0]);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		fail("waitpid");
+	if (!WIFEXITED(status) || WEXITSTATUS(status)) {
+		fprintf(stderr, "command failed: %s\n", argv[0]);
+		exit(KSFT_FAIL);
+	}
+}
+
+static struct rtattr *add_attr(struct nlmsghdr *nh, unsigned short type,
+			       const void *data, unsigned short len)
+{
+	struct rtattr *attr = (void *)nh + NLMSG_ALIGN(nh->nlmsg_len);
+
+	attr->rta_type = type;
+	attr->rta_len = RTA_LENGTH(len);
+	if (len)
+		memcpy(RTA_DATA(attr), data, len);
+	nh->nlmsg_len = NLMSG_ALIGN(nh->nlmsg_len) + RTA_ALIGN(attr->rta_len);
+	return attr;
+}
+
+/* Probe the kernel errno before treating any actual tc command failure as fatal. */
+static void require_qdisc(const char *kind)
+{
+	struct {
+		struct nlmsghdr nh;
+		struct tcmsg tc;
+		char attrs[128];
+	} req = {
+		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct tcmsg)),
+		.nh.nlmsg_type = RTM_NEWQDISC,
+		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK | NLM_F_CREATE | NLM_F_EXCL,
+		.nh.nlmsg_seq = 1,
+		.tc.tcm_family = AF_UNSPEC,
+		.tc.tcm_parent = TC_H_ROOT,
+		.tc.tcm_handle = 0x10000,
+	};
+	struct sockaddr_nl addr = {.nl_family = AF_NETLINK};
+	union {
+		struct nlmsghdr nh;
+		char buf[512];
+	} reply;
+	struct pollfd pfd = {.events = POLLIN};
+	struct nlmsgerr *error;
+	ssize_t len;
+	int fd;
+
+	req.tc.tcm_ifindex = if_nametoindex(DEV);
+	if (!req.tc.tcm_ifindex)
+		fail("prerequisite device");
+	add_attr(&req.nh, TCA_KIND, kind, strlen(kind) + 1);
+	if (!strcmp(kind, "cbs")) {
+		struct tc_cbs_qopt opt = {
+			.hicredit = 750,
+			.locredit = -750,
+			.idleslope = 50000,
+			.sendslope = -50000,
+		};
+		struct rtattr *options = add_attr(&req.nh, TCA_OPTIONS, NULL, 0);
+
+		add_attr(&req.nh, TCA_CBS_PARMS, &opt, sizeof(opt));
+		options->rta_len = (void *)&req + req.nh.nlmsg_len - (void *)options;
+	} else {
+		struct tc_prio_qopt opt = {.bands = 3};
+
+		add_attr(&req.nh, TCA_OPTIONS, &opt, sizeof(opt));
+	}
+	fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
+	if (fd < 0)
+		fail("prerequisite netlink socket");
+	if (sendto(fd, &req, req.nh.nlmsg_len, 0,
+		   (struct sockaddr *)&addr, sizeof(addr)) != req.nh.nlmsg_len)
+		fail("prerequisite qdisc request");
+	pfd.fd = fd;
+	if (poll(&pfd, 1, 5000) <= 0) {
+		errno = ETIMEDOUT;
+		fail("prerequisite qdisc timeout");
+	}
+	len = recv(fd, &reply, sizeof(reply), 0);
+	if (len < 0)
+		fail("prerequisite qdisc reply");
+	close(fd);
+	if (len < (ssize_t)NLMSG_LENGTH(sizeof(*error)) ||
+	    reply.nh.nlmsg_len < NLMSG_LENGTH(sizeof(*error)) ||
+	    reply.nh.nlmsg_len > len ||
+	    reply.nh.nlmsg_type != NLMSG_ERROR || reply.nh.nlmsg_seq != 1) {
+		errno = EPROTO;
+		fail("prerequisite qdisc reply");
+	}
+	error = NLMSG_DATA(&reply.nh);
+	if (error->error == -ENOENT || error->error == -EOPNOTSUPP) {
+		ksft_print_msg("needs %s qdisc support\n", kind);
+		exit(KSFT_SKIP);
+	}
+	if (error->error) {
+		errno = -error->error;
+		fail("prerequisite qdisc creation");
+	}
+	CMD("tc", "qdisc", "del", "dev", DEV, "root");
+}
+
+static void configure_cbs(char *verb, int band)
+{
+	char parent[16], handle[16];
+
+	snprintf(parent, sizeof(parent), "1:%d", band);
+	snprintf(handle, sizeof(handle), "%d0:", band);
+	CMD("tc", "qdisc", verb, "dev", DEV, "parent", parent,
+	    "handle", handle, "cbs", "idleslope", "50000",
+	    "sendslope", "-50000", "hicredit", "750",
+	    "locredit", "-750", "offload", "0");
+}
+
+struct sender {
+	int fd;
+	unsigned char frame[SIZE];
+	int error;
+};
+
+static void *send_frames(void *arg)
+{
+	struct sender *tx = arg;
+	int i;
+
+	for (i = 0; i < COUNT; i++) {
+		if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
+			tx->error = errno;
+			break;
+		}
+	}
+	return NULL;
+}
+
+static uint64_t timestamp(void)
+{
+	struct timespec ts;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts))
+		fail("clock_gettime");
+	return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
+}
+
+static double measure(const char *dev, int tap, int band, const char *phase)
+{
+	struct sockaddr_ll addr = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(0x88b5),
+	};
+	struct sender tx = {};
+	struct pollfd pfd = {.fd = tap, .events = POLLIN};
+	unsigned char buffer[65536];
+	uint64_t first = 0, last = 0;
+	unsigned int priority = 0x10000 | band;
+	pthread_t thread;
+	double seconds, mbps;
+	int n = 0;
+	ssize_t len;
+
+	while (poll(&pfd, 1, 0) > 0)
+		if (read(tap, buffer, sizeof(buffer)) < 0)
+			fail("drain TAP");
+	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
+	if (tx.fd < 0)
+		fail("socket");
+	addr.sll_ifindex = if_nametoindex(dev);
+	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
+		fail("bind");
+	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
+		fail("SO_PRIORITY");
+	memset(tx.frame, band, sizeof(tx.frame));
+	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
+	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
+	if (pthread_create(&thread, NULL, send_frames, &tx))
+		fail("pthread_create");
+	while (n < COUNT) {
+		if (poll(&pfd, 1, 10000) <= 0) {
+			fprintf(stderr, "TAP timeout after %d frames\n", n);
+			exit(KSFT_FAIL);
+		}
+		len = read(tap, buffer, sizeof(buffer));
+		if (len < 0)
+			fail("TAP read");
+		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
+			continue;
+		last = timestamp();
+		if (!n)
+			first = last;
+		n++;
+	}
+	pthread_join(thread, NULL);
+	if (tx.error) {
+		errno = tx.error;
+		fail("send");
+	}
+	close(tx.fd);
+	seconds = (last - first) / 1e9;
+	mbps = (COUNT - 1) * SIZE * 8 / seconds / 1e6;
+	ksft_print_msg("phase=%s dev=%s band=%d frames=%d seconds=%.6f mbps=%.3f\n",
+		       phase, dev, band, n, seconds, mbps);
+	fflush(stdout);
+	return mbps;
+}
+
+static int open_tap(const char *dev)
+{
+	struct ifreq ifr = {.ifr_flags = IFF_TAP | IFF_NO_PI};
+	char ipv6_path[128];
+	FILE *setting;
+	int tap;
+
+	tap = open("/dev/net/tun", O_RDWR | O_CLOEXEC);
+	if (tap < 0) {
+		if (errno == ENOENT || errno == ENODEV || errno == ENXIO) {
+			ksft_print_msg("needs /dev/net/tun\n");
+			exit(KSFT_SKIP);
+		}
+		fail("open TAP");
+	}
+	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", dev);
+	if (ioctl(tap, TUNSETIFF, &ifr))
+		fail("TUNSETIFF");
+	snprintf(ipv6_path, sizeof(ipv6_path),
+		 "/proc/sys/net/ipv6/conf/%s/disable_ipv6", dev);
+	setting = fopen(ipv6_path, "w");
+	if (setting) {
+		fputs("1\n", setting);
+		fclose(setting);
+	}
+	return tap;
+}
+
+static int link_monitor(void)
+{
+	struct sockaddr_nl addr = {
+		.nl_family = AF_NETLINK,
+		.nl_groups = RTMGRP_LINK,
+	};
+	int fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
+
+	if (fd < 0 || bind(fd, (struct sockaddr *)&addr, sizeof(addr)))
+		fail("link monitor");
+	return fd;
+}
+
+static void set_carrier(int tap, int monitor, bool on)
+{
+	unsigned int carrier = on;
+	unsigned int index = if_nametoindex(DEV);
+	struct pollfd pfd = {.fd = monitor, .events = POLLIN};
+	uint64_t deadline = timestamp() + 5000000000ULL;
+
+	if (ioctl(tap, TUNSETCARRIER, &carrier))
+		fail("TUNSETCARRIER");
+	/* Wait for linkwatch's RTM_NEWLINK after its NETDEV_CHANGE notifier. */
+	for (;;) {
+		char buffer[8192];
+		struct nlmsghdr *nh;
+		ssize_t len;
+
+		if (timestamp() >= deadline) {
+			errno = ETIMEDOUT;
+			fail("carrier notification");
+		}
+		if (poll(&pfd, 1, 1000) < 0)
+			fail("link monitor poll");
+		if (!(pfd.revents & POLLIN))
+			continue;
+		len = recv(monitor, buffer, sizeof(buffer), 0);
+		if (len < 0)
+			fail("link notification");
+		for (nh = (struct nlmsghdr *)buffer; NLMSG_OK(nh, len);
+		     nh = NLMSG_NEXT(nh, len)) {
+			struct ifinfomsg *ifi = NLMSG_DATA(nh);
+			struct rtattr *attr;
+			int left;
+
+			if (nh->nlmsg_type != RTM_NEWLINK ||
+			    nh->nlmsg_len < NLMSG_LENGTH(sizeof(*ifi)) ||
+			    ifi->ifi_index != (int)index)
+				continue;
+			left = IFLA_PAYLOAD(nh);
+			for (attr = IFLA_RTA(ifi); RTA_OK(attr, left);
+			     attr = RTA_NEXT(attr, left)) {
+				if (attr->rta_type == IFLA_CARRIER &&
+				    RTA_PAYLOAD(attr) >= 1 &&
+				    *(unsigned char *)RTA_DATA(attr) == carrier) {
+					if (!(ifi->ifi_flags & IFF_UP)) {
+						fprintf(stderr, "link was administratively down\n");
+						exit(KSFT_FAIL);
+					}
+					ksft_print_msg("carrier=%u RTM_NEWLINK IFF_UP=1\n",
+						       carrier);
+					return;
+				}
+			}
+		}
+	}
+}
+
+static int run_scenario(bool change)
+{
+	double notified[2], refreshed[2], control_before, control_after;
+	int tap, band, monitor = -1, control;
+	const char *phase;
+	struct utsname uts;
+	bool pass, control_pass;
+
+	uname(&uts);
+	ksft_print_msg("kernel=%s machine=%s event=%s\n",
+		       uts.release, uts.machine,
+		       change ? "NETDEV_CHANGE" : "NETDEV_UP");
+	if (unshare(CLONE_NEWNET))
+		fail("unshare");
+	tap = open_tap(DEV);
+	require_qdisc("prio");
+	require_qdisc("cbs");
+	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
+	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
+	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
+	if (change)
+		CMD("ip", "link", "set", "dev", DEV, "up");
+	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
+	    "prio", "bands", "3");
+	configure_cbs("add", 1);
+	configure_cbs("add", 2);
+	control = open_tap(CONTROL_DEV);
+	CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
+	CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
+	    "duplex", "full", "autoneg", "off");
+	CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
+	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
+	    "prio", "bands", "3");
+	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
+	    "handle", "10:", "cbs", "idleslope", "5000",
+	    "sendslope", "-5000", "hicredit", "750",
+	    "locredit", "-750", "offload", "0");
+	control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
+	if (change) {
+		monitor = link_monitor();
+		set_carrier(tap, monitor, false);
+	}
+	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
+	if (change) {
+		set_carrier(tap, monitor, true);
+		close(monitor);
+	} else {
+		CMD("ip", "link", "set", "dev", DEV, "up");
+	}
+	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
+	for (band = 1; band <= 2; band++)
+		notified[band - 1] = measure(DEV, tap, band, phase);
+	control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
+	configure_cbs("change", 1);
+	configure_cbs("change", 2);
+	for (band = 1; band <= 2; band++)
+		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
+	pass = true;
+	for (band = 0; band < 2; band++) {
+		/* Allow 20% scheduling jitter around the 50 Mbit/s idleslope. */
+		bool rate_ok = refreshed[band] > 40 && refreshed[band] < 60;
+
+		ksft_print_msg("%s: band=%d refreshed rate within 40..60 Mbit/s\n",
+			       rate_ok ? "PASS" : "FAIL", band + 1);
+		pass &= rate_ok && notified[band] > refreshed[band] * .6;
+	}
+	ksft_print_msg("%s: both CBS instances track the new link speed\n",
+		       pass ? "PASS" : "FAIL");
+	control_pass = control_after > control_before * .6 &&
+		       control_after < control_before / .6;
+
+	ksft_print_msg("%s: unrelated CBS instance keeps its own link speed\n",
+		       control_pass ? "PASS" : "FAIL");
+	pass &= control_pass;
+	close(control);
+	close(tap);
+	return pass ? KSFT_PASS : KSFT_FAIL;
+}
+
+static int run_case(bool change)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (!pid)
+		exit(run_scenario(change));
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid");
+	if (!WIFEXITED(status))
+		return KSFT_FAIL;
+
+	switch (WEXITSTATUS(status)) {
+	case KSFT_PASS:
+		return KSFT_PASS;
+	case KSFT_SKIP:
+		return KSFT_SKIP;
+	default:
+		return KSFT_FAIL;
+	}
+}
+
+int main(void)
+{
+	bool can_run = true;
+	static const char * const cmds[] = { "ip", "tc", "ethtool" };
+	unsigned int i;
+
+	ksft_print_header();
+
+	if (geteuid()) {
+		ksft_print_msg("needs root privileges\n");
+		can_run = false;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cmds); i++) {
+		if (!have_command(cmds[i])) {
+			ksft_print_msg("missing command: %s\n", cmds[i]);
+			can_run = false;
+		}
+	}
+
+	if (!can_run)
+		ksft_exit_skip("missing prerequisites\n");
+
+	ksft_set_plan(2);
+	ksft_test_result_report(run_case(false),
+				"NETDEV_UP updates all CBS instances\n");
+	ksft_test_result_report(run_case(true),
+				"NETDEV_CHANGE updates all CBS instances\n");
+
+	if (ksft_get_xskip_cnt() == 2) {
+		ksft_print_cnts();
+		return KSFT_SKIP;
+	}
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 18dfb45fb9..81b8313cb0 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -106,6 +106,7 @@ CONFIG_NET_L3_MASTER_DEV=y
 CONFIG_NET_NS=y
 CONFIG_NET_NSH=m
 CONFIG_NET_PKTGEN=m
+CONFIG_NET_SCH_CBS=m
 CONFIG_NET_SCH_ETF=m
 CONFIG_NET_SCH_FQ=m
 CONFIG_NET_SCH_FQ_CODEL=m
-- 
2.54.0 (Apple Git-157)

