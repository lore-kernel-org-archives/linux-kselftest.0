Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602167;
	b=ifqyW0SZNu6hE0LGdk3mOOdIs+bNJaotZk/H39o1kUCRWA+Cu1uLPz5FRf4CggL2Mn14
	 jdAJaDEXMRz4fMN0HcyiDmzh7mryoXNU+nmOqQkPsW7Qhi24wYcgK8VlOAq+dV0YDEaDD
	 e3WcXLtjMdoZw+FbGSZuWSvwI1N7oyKHXJjZcybUWWMS4Zh8GfyZwkOCny6amiXT8Ql3R
	 9RHtaYXzg3C8XG64N250mgPzsv4QZviPfQYN12V9D5cDm7NOWlOLCBiXfwZGxBmu5RJMt
	 smqGZwxIeJqwFWCXnSwON9RcyUc/9McPrx70TUFbyLx6zCPNo1+JvrNQ1IItHVYUwqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602167;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XI6JBTZsJmiyMQd1iJ3zytENgP/hvWVZyzducb0xtEM=;
	b=dgpNWr26JE8whYzzlsxj0drhMtJvv2nWhvoXcV7xXZrMm1esJk81NgGI0YmyrcWA70Tx
	 K/tWBJAns2u9Z7Tdn6b5rWeOg1OL5gLwAOn5FrnEYHZL+fpEPD0n4vpYZUiZCzWnjlruJ
	 p1zaBppn3IJcZPeI7yR13h69WdJIOAPWGkBtrXLpc6f62nsZTPepLQLufoXbgk4t025GR
	 Iu6unzJAKlEuyfqDT6VgBz8yXHafpjwcl2HAgSFsZfBPMRY7zqQGUuCVWMGzFKTK0HzS5
	 5AQidItrPrH0qs6ioRYtXLAM/iUYZ4zo0rpJuHM0Ey4DeRz92UJyOxD11vmpvGqm83w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka6TqxCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63F9606A31F;
	Wed, 30 Dec 2026 03:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka6TqxCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BB81F000DA;
	Wed, 30 Dec 2026 03:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798602167;
	bh=XI6JBTZsJmiyMQd1iJ3zytENgP/hvWVZyzducb0xtEM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ka6TqxCnfzl+H/tlk14iK72iU5tHJdH1rzHVn8ZMiA3pryEOmkbwvlTIsDLtm+6rz
	 MqxYf4VKQsBvuADO+JXxA53AvMc4Fb++NuZ9umINe/niBMk1uwLcsKoxqIem1u9LWF
	 TGnSxNMgSY72acssUcyhrrGETeGWbd6GH4zRDjdjmErAcxNHFch+IvqcDGi7saVzjy
	 8rK4YasWZFONPyh6SFVqnK7/k4L7QKtgMuWZ/UydQBP/JmJHuglZgf/B1ypQpvB13h
	 crmaPV59xe9nIihL7RLPqaBfPTsSW9FJMhVmrtk1g4vIBTS+IZ8aLYOuq6mANhaDxF
	 bFAaf5hKwKmPA==
Subject:
 Re: [PATCH net v3 2/2] selftests: net: add CBS link change notifier test
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: vinicius.gomes@intel.com, netdev@vger.kernel.org, xuanqiang.luo@linux.dev,
 victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 30 Dec 2026 03:42:46 +0000
Message-ID: <179860216610.2435140.13179778943101452279@kernel.org>
In-Reply-To: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
References: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] run_scenario() in tools/testing/selftests/net/cbs_notifier.c
  checks the post-notification rate only against a lower bound…
- [Medium] cbs_notifier is registered in TEST_GEN_PROGS and hard-fails on
  absolute throughput measured over a window of about 48 ms…
- [Medium] On 32-bit kernels the new test is expected to fail even with
  the notifier fix applied, and it cannot distinguish the stale 10…
- [Medium] The fixed 40..60 Mbit/s acceptance range in run_scenario()
  fails on a correct CBS implementation when high-resolution timers are…
- [Medium] measure() derives the shaped rate from user-space timestamps
  taken when the reader thread handles the first and last frame, not…
- [Low] Missing prerequisites other than the qdiscs, the three commands
  and /dev/net/tun are reported as FAIL instead of SKIP.
- [Low] run_scenario() creates the unrelated CBS instance after both
  target instances, so cbs_dev_notifier() always visits it before either…
- [Low] If send() fails in the sender thread, measure() never reports it.
- [Low] have_command() and run() use different search paths when PATH is
  unset.
- [Low] selftests: net: poll() busy-spin in set_carrier() and errno
  overwrite
- [Low] selftests: net: wrong pthread_create() errno and poll() error in
  measure()
- [Low] selftests: net: have_command() uses bare exit() after
  ksft_print_header()
- [Low] selftests: net: unchecked if_nametoindex() in measure() and
  set_carrier()

--

selftests: net: add CBS link change notifier test

This commit adds a kselftest that attaches two software CBS qdiscs to a TAP
device, changes the advertised link speed and measures the shaped throughput
after NETDEV_UP and NETDEV_CHANGE. The notified rates are compared with the
rates seen after reapplying the same CBS parameters, and an unrelated CBS
instance on a second TAP device checks that other devices are skipped.

> diff --git a/tools/testing/selftests/net/cbs_notifier.c b/tools/testing/selftests/net/cbs_notifier.c
> new file mode 100644
> index 0000000000000..4987765a9329e
> --- /dev/null
> +++ b/tools/testing/selftests/net/cbs_notifier.c
> @@ -0,0 +1,518 @@

[ ... ]

> +static bool have_command(const char *name)
> +{
> +	const char *env_path = getenv("PATH");
> +	char *path, *saved, *dir;
> +	bool found = false;
> +
> +	if (!env_path)
> +		env_path = "/sbin:/usr/sbin:/bin:/usr/bin";

[ ... ]

> +static void run(char *const argv[])
> +{
> +	pid_t pid = fork();
> +	int status;
> +
> +	if (pid < 0)
> +		fail("fork");
> +	if (!pid) {
> +		execvp(argv[0], argv);
> +		fail(argv[0]);
> +	}

[Severity: Low]
Can have_command() and run() in cbs_notifier.c disagree about where to find
a tool when PATH is unset?

have_command() falls back to "/sbin:/usr/sbin:/bin:/usr/bin", but that value
is never exported. execvp() in run() then does its own lookup with the C
library default path, typically "/bin:/usr/bin" on glibc.

If tc or ethtool is installed only in /sbin or /usr/sbin, the prerequisite
check succeeds, the first execvp() of that command fails with ENOENT, and
both cases are reported as failures.

[ ... ]

> +static void *send_frames(void *arg)
> +{
> +	struct sender *tx = arg;
> +	int i;
> +
> +	for (i = 0; i < COUNT; i++) {
> +		if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
> +			tx->error = errno;
> +			break;
> +		}
> +	}
> +	return NULL;
> +}

[ ... ]

> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{

[ ... ]

> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");
> +	while (n < COUNT) {
> +		if (poll(&pfd, 1, 10000) <= 0) {
> +			fprintf(stderr, "TAP timeout after %d frames\n", n);
> +			exit(KSFT_FAIL);
> +		}
> +		len = read(tap, buffer, sizeof(buffer));
> +		if (len < 0)
> +			fail("TAP read");
> +		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
> +			continue;
> +		last = timestamp();
> +		if (!n)
> +			first = last;
> +		n++;
> +	}
> +	pthread_join(thread, NULL);
> +	if (tx.error) {
> +		errno = tx.error;
> +		fail("send");
> +	}

[Severity: Low]
Will fail() print the right error in measure() if pthread_create()
fails?

pthread_create() returns the error number and does not set errno, but
fail() calls perror(), which prints whatever errno held before. That can
be an unrelated error, or "Success". The tx.error path later in
measure() already assigns errno before calling fail(). Could the return
value of pthread_create() be handled the same way?

The poll() call in the receive loop just below also mixes up two cases.
A return value of -1 is treated like a timeout, so an error such as
EINTR is printed as "TAP timeout after %d frames" and errno is never
shown. Should negative returns be reported separately, with EINTR
retried?

[Severity: Low]
Can this loop in set_carrier() spin if the monitor socket reports an
error without POLLIN?

poll() always returns POLLERR, POLLHUP and POLLNVAL in revents, even
though only POLLIN is requested. For a netlink socket, datagram_poll()
reports EPOLLERR while sk->sk_err is set, for example to ENOBUFS by
netlink_overrun(). If the receive queue is empty at that point, the
POLLIN test takes the continue path, so recv() is never called and
sk_err is never cleared.

Each poll() then returns immediately and the loop burns CPU until the
5 second deadline expires. The test fails with ETIMEDOUT and the real
socket error is lost. Could recv() also be called on POLLERR, or the
error be reported directly?

require_qdisc() has a related problem. It handles a poll() return value
of -1 the same way as 0 and sets errno to ETIMEDOUT in both cases, so a
failure such as EINTR or ENOMEM is also reported as a timeout.

[Severity: Low]
Is this tx.error check in measure() reachable after a failed send()?

If send() fails in send_frames(), for example with ENETDOWN or ENOBUFS, the
thread records errno in tx->error and stops. Fewer than COUNT frames are then
queued, but the receive loop needs exactly COUNT matching frames before it
gets to pthread_join().

The main thread would wait 10 seconds in poll(), print "TAP timeout after %d
frames" and exit, so the real errno is lost and a transmit error looks like a
CBS shaping stall.

Could the timeout path look at the sender error as well?

> +	close(tx.fd);
> +	seconds = (last - first) / 1e9;
> +	mbps = (COUNT - 1) * SIZE * 8 / seconds / 1e6;

[Severity: Medium]
Does this calculation in measure() give the shaped rate if the reader thread
is delayed before its first read()?

Both timestamps record when user space handled a frame, not when CBS released
it. The sender starts in pthread_create() before first is set, and with
txqueuelen 1000 the TAP ring can hold all 200 frames. A late first read
shortens the measured window while all 199 intervals are still counted.

At 50 Mbit/s the sample takes about 47.8 ms. If the first read is 10 ms late
and the backlog is then drained, the window is about 37.8 ms and the result
is about 63 Mbit/s, which fails this check in run_scenario():

    refreshed[band] < 60

In the other direction, a stale 10 Mbit/s instance needs about 263 ms for the
sample. If the first read is delayed by roughly 185 to 215 ms, could the
notified rate check pass with the stale port rate still in place?

[ ... ]

> +static int run_scenario(bool change)
> +{

[ ... ]

> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");

[Severity: Low]
Should missing prerequisites here be reported as KSFT_SKIP instead of
KSFT_FAIL? The commit message says:

    Skip only when prerequisites are missing.

main() in cbs_notifier.c checks only geteuid() for privileges, so these cases
all end up in fail(), which exits with KSFT_FAIL:

    run_scenario(): unshare(CLONE_NEWNET)
        EPERM without CAP_SYS_ADMIN, EINVAL without CONFIG_NET_NS

    open_tap(): ioctl(tap, TUNSETIFF, &ifr)
        EPERM without CAP_NET_ADMIN

    measure(): socket(AF_PACKET, SOCK_RAW, htons(0x88b5))
        EPERM without CAP_NET_RAW, EAFNOSUPPORT without CONFIG_PACKET

> +	tap = open_tap(DEV);
> +	require_qdisc("prio");
> +	require_qdisc("cbs");

[ ... ]

> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	control = open_tap(CONTROL_DEV);

[Severity: Low]
This isn't a problem with the current kernel code, but does this creation
order in run_scenario() leave part of the "skips other devices" check
uncovered?

cbs_init() in net/sched/sch_cbs.c inserts at the head of the list:

    list_add(&q->cbs_list, &cbs_list);

The control instance is created last, so cbs_dev_notifier() always visits
control, then band 2, then band 1. A non-matching entry is only ever seen
before the first match, never after it.

A notifier that stopped comparing devices once found was set, and then updated
every remaining entry, would pass both cases. Could the control instance be
created between the two target instances to cover both orderings?

[ ... ]

> +	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
> +	for (band = 1; band <= 2; band++)
> +		notified[band - 1] = measure(DEV, tap, band, phase);
> +	control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = true;
> +	for (band = 0; band < 2; band++) {
> +		/* Allow 20% scheduling jitter around the 50 Mbit/s idleslope. */
> +		bool rate_ok = refreshed[band] > 40 && refreshed[band] < 60;

[Severity: Medium]
Will this range check in run_scenario() fail on 32-bit kernels even with the
notifier fix applied?

cbs_dequeue_soft() in net/sched/sch_cbs.c computes the transmission time as:

    q->last = now + div64_s64(len * NSEC_PER_SEC,
                              atomic64_read(&q->port_rate));

len is an int and NSEC_PER_SEC is 1000000000L, so on 32-bit the product is
evaluated in 32 bits before it reaches div64_s64(). For the 1500-byte frames
used here it wraps from 1500000000000 to 1056413696, and the transmission
time wait almost disappears.

With locredit at -750, the credit deficit is 750 bytes at both 10 Mbit/s and
100 Mbit/s. That leaves about 120 us per frame, or about 100 Mbit/s, at
either port speed, so the test also can't tell a stale port rate from a
refreshed one.

The overflow itself predates this series, but the new test depends on that
calculation. Could the overflow be fixed first, or affected kernels be
handled in the test?

[Severity: Medium]
What happens to this 40..60 Mbit/s range in run_scenario() when
high-resolution timers are unavailable, either with CONFIG_HIGH_RES_TIMERS=n
or highres=off?

At 50 Mbit/s the 1500-byte frames need an average spacing of 240 us, and CBS
resumes transmission from an hrtimer:

    cbs_dequeue_soft()
      qdisc_watchdog_schedule_ns()
        hrtimer_start_range_ns()

Without active high-resolution mode, that timer is only serviced from the
periodic tick by hrtimer_run_queues(). At HZ=1000 this is about one frame per
millisecond, or about 12 Mbit/s, and less at lower HZ, so a correct CBS
implementation would fail the > 40 check.

The test doesn't check the timer resolution, and
tools/testing/selftests/net/config doesn't request CONFIG_HIGH_RES_TIMERS.
Should it do one or both?

> +
> +		ksft_print_msg("%s: band=%d refreshed rate within 40..60 Mbit/s\n",
> +			       rate_ok ? "PASS" : "FAIL", band + 1);
> +		pass &= rate_ok && notified[band] > refreshed[band] * .6;

[Severity: Medium]
Should notified[band] have an upper bound here in run_scenario() as well?

If cbs_dev_notifier() stored a port_rate that is too high, or zero, the
instance would run far above the 50 Mbit/s idleslope. For example, with a
zero port_rate, credits_from_len() returns S64_MAX and q->last is set to now,
which leaves the instance effectively unshaped.

In those cases notified[band] is well above refreshed[band] * .6, so the
check passes and the test reports that both instances track the new link
speed.

The 40..60 window doesn't catch this, because refreshed[] is measured after
configure_cbs("change", ...) has already repaired the cached rate:

    cbs_change()
      cbs_set_port_rate()

The unrelated device check just below is bounded on both sides. Could the
40..60 window, or another upper bound, be applied to notified[band] too?

> +	}
> +	ksft_print_msg("%s: both CBS instances track the new link speed\n",
> +		       pass ? "PASS" : "FAIL");
> +	control_pass = control_after > control_before * .6 &&
> +		       control_after < control_before / .6;

[ ... ]

> +	return pass ? KSFT_PASS : KSFT_FAIL;

[Severity: Medium]
Can this return in run_scenario() report a CBS regression on a correct kernel
when the machine is slow, for example with KASAN or lockdep enabled or on a
loaded VM?

Each sample in measure() covers about 47.8 ms at 50 Mbit/s, and the 40 Mbit/s
limit corresponds to about 59.7 ms. About 12 ms of accumulated delay is
enough to fail, and CBS recovers little of a stall because recovered credits
are capped at hicredit, which is 750 bytes here.

The binary is in TEST_GEN_PROGS, so every net kselftest run executes it, and
there is no retry or KSFT_MACHINE_SLOW check.

Other timing or rate sensitive tests relax the result on slow machines.
validate_timestamp() in tools/testing/selftests/net/txtimestamp.c does:

    if (!getenv("KSFT_MACHINE_SLOW"))
            test_failed = true;

and forwarding/sch_tbf_core.sh wraps its shaper rate check in xfail_on_slow.
Could something similar be used here?

> +}

[ ... ]

> @@ -0,0 +1,518 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Standalone CBS notifier regression test. Run as root. */
> +#define _GNU_SOURCE
> +#include <arpa/inet.h>
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <linux/if_tun.h>
> +#include <linux/pkt_sched.h>
> +#include <linux/rtnetlink.h>
> +#include <net/if.h>
> +#include <netpacket/packet.h>
> +#include <poll.h>
> +#include <pthread.h>
> +#include <sched.h>
> +#include <stdbool.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <sys/socket.h>
> +#include <sys/utsname.h>
> +#include <sys/wait.h>
> +#include <time.h>
> +#include <unistd.h>
> +
> +#include "kselftest.h"
> +
> +#define DEV "cbstest0"
> +#define CONTROL_DEV "cbscontrol0"
> +#define COUNT 200
> +#define SIZE 1500
> +#define CMD(...) run((char *const[]){__VA_ARGS__, NULL})
> +
> +static void fail(const char *what)
> +{
> +	perror(what);
> +	exit(KSFT_FAIL);
> +}
> +
> +static bool have_command(const char *name)
> +{
> +	const char *env_path = getenv("PATH");
> +	char *path, *saved, *dir;
> +	bool found = false;
> +
> +	if (!env_path)
> +		env_path = "/sbin:/usr/sbin:/bin:/usr/bin";
> +
> +	path = strdup(env_path);
> +	if (!path)
> +		fail("strdup");
> +
> +	for (dir = strtok_r(path, ":", &saved); dir;
> +	     dir = strtok_r(NULL, ":", &saved)) {
> +		char full[PATH_MAX];
> +
> +		snprintf(full, sizeof(full), "%s/%s", dir, name);
> +		if (!access(full, X_OK)) {
> +			found = true;
> +			break;
> +		}
> +	}
> +
> +	free(path);
> +	return found;
> +}
> +
> +static void run(char *const argv[])
> +{
> +	pid_t pid = fork();
> +	int status;
> +
> +	if (pid < 0)
> +		fail("fork");
> +	if (!pid) {
> +		execvp(argv[0], argv);
> +		fail(argv[0]);
> +	}
> +	if (waitpid(pid, &status, 0) != pid)
> +		fail("waitpid");
> +	if (!WIFEXITED(status) || WEXITSTATUS(status)) {
> +		fprintf(stderr, "command failed: %s\n", argv[0]);
> +		exit(KSFT_FAIL);
> +	}
> +}
> +
> +static struct rtattr *add_attr(struct nlmsghdr *nh, unsigned short type,
> +			       const void *data, unsigned short len)
> +{
> +	struct rtattr *attr = (void *)nh + NLMSG_ALIGN(nh->nlmsg_len);
> +
> +	attr->rta_type = type;
> +	attr->rta_len = RTA_LENGTH(len);
> +	if (len)
> +		memcpy(RTA_DATA(attr), data, len);
> +	nh->nlmsg_len = NLMSG_ALIGN(nh->nlmsg_len) + RTA_ALIGN(attr->rta_len);
> +	return attr;
> +}
> +
> +/* Probe the kernel errno before treating any actual tc command failure as fatal. */
> +static void require_qdisc(const char *kind)
> +{
> +	struct {
> +		struct nlmsghdr nh;
> +		struct tcmsg tc;
> +		char attrs[128];
> +	} req = {
> +		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct tcmsg)),
> +		.nh.nlmsg_type = RTM_NEWQDISC,
> +		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK | NLM_F_CREATE | NLM_F_EXCL,
> +		.nh.nlmsg_seq = 1,
> +		.tc.tcm_family = AF_UNSPEC,
> +		.tc.tcm_parent = TC_H_ROOT,
> +		.tc.tcm_handle = 0x10000,
> +	};
> +	struct sockaddr_nl addr = {.nl_family = AF_NETLINK};
> +	union {
> +		struct nlmsghdr nh;
> +		char buf[512];
> +	} reply;
> +	struct pollfd pfd = {.events = POLLIN};
> +	struct nlmsgerr *error;
> +	ssize_t len;
> +	int fd;
> +
> +	req.tc.tcm_ifindex = if_nametoindex(DEV);
> +	if (!req.tc.tcm_ifindex)
> +		fail("prerequisite device");
> +	add_attr(&req.nh, TCA_KIND, kind, strlen(kind) + 1);
> +	if (!strcmp(kind, "cbs")) {
> +		struct tc_cbs_qopt opt = {
> +			.hicredit = 750,
> +			.locredit = -750,
> +			.idleslope = 50000,
> +			.sendslope = -50000,
> +		};
> +		struct rtattr *options = add_attr(&req.nh, TCA_OPTIONS, NULL, 0);
> +
> +		add_attr(&req.nh, TCA_CBS_PARMS, &opt, sizeof(opt));
> +		options->rta_len = (void *)&req + req.nh.nlmsg_len - (void *)options;
> +	} else {
> +		struct tc_prio_qopt opt = {.bands = 3};
> +
> +		add_attr(&req.nh, TCA_OPTIONS, &opt, sizeof(opt));
> +	}
> +	fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
> +	if (fd < 0)
> +		fail("prerequisite netlink socket");
> +	if (sendto(fd, &req, req.nh.nlmsg_len, 0,
> +		   (struct sockaddr *)&addr, sizeof(addr)) != req.nh.nlmsg_len)
> +		fail("prerequisite qdisc request");
> +	pfd.fd = fd;
> +	if (poll(&pfd, 1, 5000) <= 0) {
> +		errno = ETIMEDOUT;
> +		fail("prerequisite qdisc timeout");
> +	}
> +	len = recv(fd, &reply, sizeof(reply), 0);
> +	if (len < 0)
> +		fail("prerequisite qdisc reply");
> +	close(fd);
> +	if (len < (ssize_t)NLMSG_LENGTH(sizeof(*error)) ||
> +	    reply.nh.nlmsg_len < NLMSG_LENGTH(sizeof(*error)) ||
> +	    reply.nh.nlmsg_len > len ||
> +	    reply.nh.nlmsg_type != NLMSG_ERROR || reply.nh.nlmsg_seq != 1) {
> +		errno = EPROTO;
> +		fail("prerequisite qdisc reply");
> +	}
> +	error = NLMSG_DATA(&reply.nh);
> +	if (error->error == -ENOENT || error->error == -EOPNOTSUPP) {
> +		ksft_print_msg("needs %s qdisc support\n", kind);
> +		exit(KSFT_SKIP);
> +	}
> +	if (error->error) {
> +		errno = -error->error;
> +		fail("prerequisite qdisc creation");
> +	}
> +	CMD("tc", "qdisc", "del", "dev", DEV, "root");
> +}
> +
> +static void configure_cbs(char *verb, int band)
> +{
> +	char parent[16], handle[16];
> +
> +	snprintf(parent, sizeof(parent), "1:%d", band);
> +	snprintf(handle, sizeof(handle), "%d0:", band);
> +	CMD("tc", "qdisc", verb, "dev", DEV, "parent", parent,
> +	    "handle", handle, "cbs", "idleslope", "50000",
> +	    "sendslope", "-50000", "hicredit", "750",
> +	    "locredit", "-750", "offload", "0");
> +}
> +
> +struct sender {
> +	int fd;
> +	unsigned char frame[SIZE];
> +	int error;
> +};
> +
> +static void *send_frames(void *arg)
> +{
> +	struct sender *tx = arg;
> +	int i;
> +
> +	for (i = 0; i < COUNT; i++) {
> +		if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
> +			tx->error = errno;
> +			break;
> +		}
> +	}
> +	return NULL;
> +}
> +
> +static uint64_t timestamp(void)
> +{
> +	struct timespec ts;
> +
> +	if (clock_gettime(CLOCK_MONOTONIC, &ts))
> +		fail("clock_gettime");
> +	return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
> +}
> +
> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{
> +	struct sockaddr_ll addr = {
> +		.sll_family = AF_PACKET,
> +		.sll_protocol = htons(0x88b5),
> +	};
> +	struct sender tx = {};
> +	struct pollfd pfd = {.fd = tap, .events = POLLIN};
> +	unsigned char buffer[65536];
> +	uint64_t first = 0, last = 0;
> +	unsigned int priority = 0x10000 | band;
> +	pthread_t thread;
> +	double seconds, mbps;
> +	int n = 0;
> +	ssize_t len;
> +
> +	while (poll(&pfd, 1, 0) > 0)
> +		if (read(tap, buffer, sizeof(buffer)) < 0)
> +			fail("drain TAP");
> +	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
> +	if (tx.fd < 0)
> +		fail("socket");
> +	addr.sll_ifindex = if_nametoindex(dev);

[Severity: Low]
Should the return value of if_nametoindex() be checked here in
measure(), and also in set_carrier()?

require_qdisc() checks it for 0, but these two callers don't. In
measure(), bind() on an AF_PACKET socket accepts sll_ifindex 0 as a
wildcard, so packet_do_bind() succeeds without a device. The send()
calls in send_frames() then fail with ENXIO, while the receive loop
waits 10 seconds in poll() and exits with a TAP timeout message.

In set_carrier(), an index of 0 never matches ifi->ifi_index in any
RTM_NEWLINK message. The loop runs until the 5 second deadline and
reports ETIMEDOUT for the carrier notification.

In both cases the lookup failure is hidden behind an unrelated timeout.
Calling fail() when the index is 0, as require_qdisc() does, would
report it directly.

> +	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("bind");
> +	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
> +		fail("SO_PRIORITY");
> +	memset(tx.frame, band, sizeof(tx.frame));
> +	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
> +	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");
> +	while (n < COUNT) {
> +		if (poll(&pfd, 1, 10000) <= 0) {
> +			fprintf(stderr, "TAP timeout after %d frames\n", n);
> +			exit(KSFT_FAIL);
> +		}
> +		len = read(tap, buffer, sizeof(buffer));
> +		if (len < 0)
> +			fail("TAP read");
> +		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
> +			continue;
> +		last = timestamp();
> +		if (!n)
> +			first = last;
> +		n++;
> +	}
> +	pthread_join(thread, NULL);
> +	if (tx.error) {
> +		errno = tx.error;
> +		fail("send");
> +	}
> +	close(tx.fd);
> +	seconds = (last - first) / 1e9;
> +	mbps = (COUNT - 1) * SIZE * 8 / seconds / 1e6;
> +	ksft_print_msg("phase=%s dev=%s band=%d frames=%d seconds=%.6f mbps=%.3f\n",
> +		       phase, dev, band, n, seconds, mbps);
> +	fflush(stdout);
> +	return mbps;
> +}
> +
> +static int open_tap(const char *dev)
> +{
> +	struct ifreq ifr = {.ifr_flags = IFF_TAP | IFF_NO_PI};
> +	char ipv6_path[128];
> +	FILE *setting;
> +	int tap;
> +
> +	tap = open("/dev/net/tun", O_RDWR | O_CLOEXEC);
> +	if (tap < 0) {
> +		if (errno == ENOENT || errno == ENODEV || errno == ENXIO) {
> +			ksft_print_msg("needs /dev/net/tun\n");
> +			exit(KSFT_SKIP);
> +		}
> +		fail("open TAP");
> +	}
> +	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", dev);
> +	if (ioctl(tap, TUNSETIFF, &ifr))
> +		fail("TUNSETIFF");
> +	snprintf(ipv6_path, sizeof(ipv6_path),
> +		 "/proc/sys/net/ipv6/conf/%s/disable_ipv6", dev);
> +	setting = fopen(ipv6_path, "w");
> +	if (setting) {
> +		fputs("1\n", setting);
> +		fclose(setting);
> +	}
> +	return tap;
> +}
> +
> +static int link_monitor(void)
> +{
> +	struct sockaddr_nl addr = {
> +		.nl_family = AF_NETLINK,
> +		.nl_groups = RTMGRP_LINK,
> +	};
> +	int fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
> +
> +	if (fd < 0 || bind(fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("link monitor");
> +	return fd;
> +}
> +
> +static void set_carrier(int tap, int monitor, bool on)
> +{
> +	unsigned int carrier = on;
> +	unsigned int index = if_nametoindex(DEV);
> +	struct pollfd pfd = {.fd = monitor, .events = POLLIN};
> +	uint64_t deadline = timestamp() + 5000000000ULL;
> +
> +	if (ioctl(tap, TUNSETCARRIER, &carrier))
> +		fail("TUNSETCARRIER");
> +	/* Wait for linkwatch's RTM_NEWLINK after its NETDEV_CHANGE notifier. */
> +	for (;;) {
> +		char buffer[8192];
> +		struct nlmsghdr *nh;
> +		ssize_t len;
> +
> +		if (timestamp() >= deadline) {
> +			errno = ETIMEDOUT;
> +			fail("carrier notification");
> +		}
> +		if (poll(&pfd, 1, 1000) < 0)
> +			fail("link monitor poll");
> +		if (!(pfd.revents & POLLIN))
> +			continue;
> +		len = recv(monitor, buffer, sizeof(buffer), 0);
> +		if (len < 0)
> +			fail("link notification");
> +		for (nh = (struct nlmsghdr *)buffer; NLMSG_OK(nh, len);
> +		     nh = NLMSG_NEXT(nh, len)) {
> +			struct ifinfomsg *ifi = NLMSG_DATA(nh);
> +			struct rtattr *attr;
> +			int left;
> +
> +			if (nh->nlmsg_type != RTM_NEWLINK ||
> +			    nh->nlmsg_len < NLMSG_LENGTH(sizeof(*ifi)) ||
> +			    ifi->ifi_index != (int)index)
> +				continue;
> +			left = IFLA_PAYLOAD(nh);
> +			for (attr = IFLA_RTA(ifi); RTA_OK(attr, left);
> +			     attr = RTA_NEXT(attr, left)) {
> +				if (attr->rta_type == IFLA_CARRIER &&
> +				    RTA_PAYLOAD(attr) >= 1 &&
> +				    *(unsigned char *)RTA_DATA(attr) == carrier) {
> +					if (!(ifi->ifi_flags & IFF_UP)) {
> +						fprintf(stderr, "link was administratively down\n");
> +						exit(KSFT_FAIL);
> +					}
> +					ksft_print_msg("carrier=%u RTM_NEWLINK IFF_UP=1\n",
> +						       carrier);
> +					return;
> +				}
> +			}
> +		}
> +	}
> +}
> +
> +static int run_scenario(bool change)
> +{
> +	double notified[2], refreshed[2], control_before, control_after;
> +	int tap, band, monitor = -1, control;
> +	const char *phase;
> +	struct utsname uts;
> +	bool pass, control_pass;
> +
> +	uname(&uts);
> +	ksft_print_msg("kernel=%s machine=%s event=%s\n",
> +		       uts.release, uts.machine,
> +		       change ? "NETDEV_CHANGE" : "NETDEV_UP");
> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");
> +	tap = open_tap(DEV);
> +	require_qdisc("prio");
> +	require_qdisc("cbs");
> +	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
> +	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
> +	if (change)
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	control = open_tap(CONTROL_DEV);
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
> +	    "duplex", "full", "autoneg", "off");
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
> +	    "handle", "10:", "cbs", "idleslope", "5000",
> +	    "sendslope", "-5000", "hicredit", "750",
> +	    "locredit", "-750", "offload", "0");
> +	control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
> +	if (change) {
> +		monitor = link_monitor();
> +		set_carrier(tap, monitor, false);
> +	}
> +	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
> +	if (change) {
> +		set_carrier(tap, monitor, true);
> +		close(monitor);
> +	} else {
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	}
> +	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
> +	for (band = 1; band <= 2; band++)
> +		notified[band - 1] = measure(DEV, tap, band, phase);
> +	control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = true;
> +	for (band = 0; band < 2; band++) {
> +		/* Allow 20% scheduling jitter around the 50 Mbit/s idleslope. */
> +		bool rate_ok = refreshed[band] > 40 && refreshed[band] < 60;
> +
> +		ksft_print_msg("%s: band=%d refreshed rate within 40..60 Mbit/s\n",
> +			       rate_ok ? "PASS" : "FAIL", band + 1);
> +		pass &= rate_ok && notified[band] > refreshed[band] * .6;
> +	}
> +	ksft_print_msg("%s: both CBS instances track the new link speed\n",
> +		       pass ? "PASS" : "FAIL");
> +	control_pass = control_after > control_before * .6 &&
> +		       control_after < control_before / .6;
> +
> +	ksft_print_msg("%s: unrelated CBS instance keeps its own link speed\n",
> +		       control_pass ? "PASS" : "FAIL");
> +	pass &= control_pass;
> +	close(control);
> +	close(tap);
> +	return pass ? KSFT_PASS : KSFT_FAIL;
> +}
> +
> +static int run_case(bool change)
> +{
> +	int status;
> +	pid_t pid;
> +
> +	pid = fork();
> +	if (pid < 0)
> +		ksft_exit_fail_perror("fork");
> +	if (!pid)
> +		exit(run_scenario(change));
> +	if (waitpid(pid, &status, 0) != pid)
> +		ksft_exit_fail_perror("waitpid");
> +	if (!WIFEXITED(status))
> +		return KSFT_FAIL;
> +
> +	switch (WEXITSTATUS(status)) {
> +	case KSFT_PASS:
> +		return KSFT_PASS;
> +	case KSFT_SKIP:
> +		return KSFT_SKIP;
> +	default:
> +		return KSFT_FAIL;
> +	}
> +}
> +
> +int main(void)
> +{
> +	bool can_run = true;
> +	static const char * const cmds[] = { "ip", "tc", "ethtool" };
> +	unsigned int i;
> +
> +	ksft_print_header();
> +
> +	if (geteuid()) {
> +		ksft_print_msg("needs root privileges\n");
> +		can_run = false;
> +	}
> +
> +	for (i = 0; i < ARRAY_SIZE(cmds); i++) {
> +		if (!have_command(cmds[i])) {
> +			ksft_print_msg("missing command: %s\n", cmds[i]);
> +			can_run = false;
> +		}
> +	}
> +
> +	if (!can_run)
> +		ksft_exit_skip("missing prerequisites\n");
> +
> +	ksft_set_plan(2);
> +	ksft_test_result_report(run_case(false),
> +				"NETDEV_UP updates all CBS instances\n");
> +	ksft_test_result_report(run_case(true),
> +				"NETDEV_CHANGE updates all CBS instances\n");
> +
> +	if (ksft_get_xskip_cnt() == 2) {
> +		ksft_print_cnts();
> +		return KSFT_SKIP;
> +	}
> +	ksft_finished();
> +}

[Severity: Low]
Should have_command() use ksft_exit_fail_perror() here instead of
fail()?

main() calls have_command() in the parent process, after
ksft_print_header() has already started the TAP output. If strdup()
fails, fail() calls perror() and a bare exit(KSFT_FAIL), so the output
ends without a "Bail out!" line or the summary counts.

fail() is fine in the children forked by run_case(), because the parent
turns their exit status into a test result. Nothing does that for the
parent itself, and run_case() already uses ksft_exit_fail_perror() for
its own fork() and waitpid() errors.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798346362.git.zhiqizhangg%40gmail.com
