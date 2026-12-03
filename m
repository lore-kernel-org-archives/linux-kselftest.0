Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339730;
	b=NM7lkRLcFGIynhccoHTWLOaAecWPJJOwvCz8nwxTdsIB/61s9JMBXbl3wkXMlQfLfSdf
	 BZAlHDvxhofDNPccy6Ca5ERpkNhskxvVH9sAwGmW0j5brdDjiHQEEEyDkPpESmSOhjd/Y
	 PbRflMu4VqmuA/8l7NkgLMbcN1aTo4Ef9HL3pzT7x7AAZnIktUYNnTM3FCOnvj859gHDr
	 x3YNnTBO5zUYfCYqz9sUFjZDgVnRa0Ia5+4kYjioY/U1lht8ObGQ8spselUI4urWGZREN
	 WgSIgM4SoUraWGnUXGh9koq1vgbHy7PrmE8uYu4T9HYax7sZeU1lyDPVaF/NShu8ycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339730;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UXUjm4b/LMAA+vsF+xzZP2tgDKZq8rf1vT3d262/eMk=;
	b=XjlwQNptpygOoFvaff30eRfhsfQilYJGb2LKFhQ4GipZUJZ0wKWrXVRFSikCQBIwppbQ
	 hX1nWRsQZHIVDElm9/GpN5YOC0jeq6vJSsiRACD3hVIc//iwm1hqi5waQ4LzJw5NfXz3B
	 RRpZKzzsYHqZpfgN0wCTi1q70tpzAQWAdyOHxxUMQJIofrZXq75t6S4845T/P2z32XkB5
	 pSVi8hXaOif5lzgQNWIbdSjYZy9LgSEY1X0IbvR4fSKkqrTlt4fVOmHdX9b3x5ydRL2h9
	 89HxSMj9xzX/kqZghzaWYz7IWVx4hX+P4CGKlx0PedTFJUZgLER6EC/YdXc5UL5NKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=eWfHOG44;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RW+iRfeM;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8F1606A336
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 23:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=eWfHOG44;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RW+iRfeM
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 7BBD2EC019C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 18:15:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 18:15:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796339728;
	 x=1796426128; bh=UXUjm4b/LMAA+vsF+xzZP2tgDKZq8rf1vT3d262/eMk=; b=
	eWfHOG44wLwaxAlfEf9IWG7MP59ftxBHAp330GAXh9smhRYUpN/7UAeFb+PjwfkQ
	6w10dlQPG8+0jqBLRF4JSIqQgOe9pd0V0H1+AVtCTACfpdTXcUvWe+BNTMe9r1/l
	w+gvsAepT6lj9WIs9OfNw1SiMnnyKlFQ+ucBo/RcQfPhk8fabg8vmhvbghQeiY+G
	JM+c6Vweq6Qy+3+SG8zoPXmMzB3WZrkoGRmEZMSwGiTQV8KV9Vsg0jBx1nAhHUtc
	sESTKksdLGLotJECK3zu6TLvtIyM6pw5yjE3IKkPWEit9MeDbxb1rHFwkR5Jmb3e
	dwHdZiP/SzJnqolgRqQ2uQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796339728; x=
	1796426128; bh=UXUjm4b/LMAA+vsF+xzZP2tgDKZq8rf1vT3d262/eMk=; b=R
	W+iRfeMsoLrm1WsQiLC9PbvAYIHGLj+AwTUzkBqqzBaKmWBTINhUifclyTx+HLBT
	s6zq4AcG5bSVtiMoSThAEwaZmNIKnv+j0q72tmu+zZxTcZ4ikOAS8/2zmWZxExlY
	7SPDyqZORb1p/VpDe/+XaalyvHUbfQnb9cfGwoJ565mEZD2LjfBX8yMgDvpQE6Zy
	youWfEbtFxLHknvlzwf7ZXEwGlh1K7uyOxdRdq8dsZ7J9zASMmqy2GRa/P2LX2Ah
	8nV0tWXaj6BN8LJAPSFtcbSXi0TjTzAzKF7Qf4SUM4zYn+efEp2glKCuXMJurDtX
	AW1GFTgddN8oF8M3fVUlA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796339728; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:ITjS+t+IeVafFw7oxDZEJA+ktjxZp/inYdU9IEMmOrYVtxA
	i6rda+qjLtaZLwb5jUtrADX5RWbANXDW9+xqMGql3kSq/lgZEF+zUFUh9YiTDzw2
	q90nX2fziMgenx1hJKCUoETznYObPtuLV+SXr/lgaGlvtHh4B5BjxPlVrjace8NB
	PrkdhOBLvk/d8P7PXHNX2UBblXcQbthr66msiyaocyR8gv4yNQ8lSPl/aeOgWbIt
	Qpr0x/UoZ59n+KscYM/U5sv3MDi7eK+GgpeD6Z+vMBCbmlscIxGmva8eYgTsXSN0
	hi3IMHRup7Yh0zaYX25Wezx/eWNad1h/dU3Sf8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:pG8qvicB9af3ULsppdD30Id1lsV7tunbiYaQap+pIZA=:FhtwO6nVT1OZwVlIW7Tt2Wy1T7UEgL0f9c5JgdnQsA8=;
X-ME-Sender: <xms:EPgRa2zSk_bGFCl0030yJYoohJh9XbSjlBgFNsz5K0U8okKuDRXSbQ>
    <xme:EPgRa1WhAqC2HOFB5bizSd7jacS1Vio2knH4u1tB1DVCY_ZPzlFjzhN-0ifdvAw4U
    WBnt03l1Fq7rgVh8x4hRB4C01wBlQU_85HyqAl7ZfIEDc-_7pQIew>
X-ME-Received: <xmr:EPgRay_nikpiFb1WFleEpXahe7aMkPf9ne3_yiIq5Hyt0RpLJr33vnv0rPctv0UsEXxomltMwpkuzzz25CvsfjHfosib7UVbnvwhqpBHjOyMOhGNOQ>
X-ME-Proxy-Cause: dmFkZTEKEnRsT1xg9x4tObnfOXGRQQwbtARVlIbpp54O4bHDz3f73BxRkcv2/fMS66awgw
    rgGQXPixBUoiEnb8JjYu+fONlT10d21kP3U62zG+xFgOcSG7m/9twLXLuT1yI2VaGBr/rQ
    76Je4/c26p/iXqKdIeV7s2XXWYvmkzHnV1kSk3qUysm0+FCF8Vdwa5h7zUsR5yp/ZsXYjP
    gBacZtIIp7BiL577YvTAqXKQLSwZk71gBrhgXJzKyT8XBG+JwN4mdQBEJmOlDuTsMjv76L
    mz690EocbAtAauNbBry1yYtU0/Xq7clIkw2O8abKdc8yFbbZmXA1bFZSdhLTsZ7WI7TekS
    Po4F7uvM/gGUQmTOQRSoYySh4E0h9O+HUAN6f/dU/z4Tgk7Qe6wW5amc7fPv3ee2GuIeFV
    T4gMqoCzuMUHDZK54UZ6jb8zdBWMun0qTEp2dX3UoOsiqxkLUzf/epMhDz3WFIGrmThlbC
    YpLBTx+q3KByG0NlTR4C8szMAQSKTyNmAltkLhLiUr4LpjoIigjD+eLutwNsU5N4JNRN9f
    g6L62jRurT8ldbbZA5xRmzlpQcXBDSuCM7ZUCpLTW4s2ve1/vYrC5FrsZcf2SzI4dHRjKV
    wqY8XBIv8ojxSH4jXg4Y3MR2Wh/zcC9OY8GXPDTuzOACM2hzZB+i2I1ok/PA
X-ME-Proxy: <xmx:EPgRa4sgL0OeK4S29TaMQWe3zQ9Bwce6K08Gewn-WSkXSTcYSRWdpw>
    <xmx:EPgRay0mMhC0QpjVVyBX3dXwLLXmqhXhpsn20bwWRzENSE6KryTwqw>
    <xmx:EPgRa9S_lO1PHiwV2tzZ1rAit6VAFK8PyQ71poMmAi6Rsdwt7QY-DA>
    <xmx:EPgRa2fnmAVeixpc1pSRcjmAFfdmY_B1QylgNLQjSYiplQ1kpgfxBw>
    <xmx:EPgRa4rL5Kmuwb3iHf7hNSsSLe2rSfe10OtxlmQvilGDGhtR7XmAebmn>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 18:15:26 -0500 (EST)
Message-ID: <bc89b0d6-73e8-4db0-bfc6-f4aeecb9b847@bsbernd.com>
Date: Fri, 4 Dec 2026 00:15:25 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 3/3] selftests/fuse: add test for FUSE_OPEN_ATOMIC
To: Jimmy Zuber <jamz@amazon.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
 Shuah Khan <shuah@kernel.org>, Jim Harris <jiharris@nvidia.com>,
 Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>,
 NeilBrown <neil@brown.name>, Joanne Koong <joannelkoong@gmail.com>
References: <20261121001608.996811-1-jamz@amazon.com>
 <20261121001608.996811-4-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261121001608.996811-4-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/21/26 01:16, Jimmy Zuber wrote:
> Add atomic_open_test. atomic_open_test contains a FUSE server that
> reads requests from /dev/fuse and counts the requests that the kernel
> sends for open(). Each test case checks the result of open(), and most
> also check the requests: for names in and out of the dcache, with
> O_CREAT, O_EXCL and O_TRUNC, for files that the VFS denies, for the
> page cache, for replies that the kernel rejects, and for servers
> without FUSE_OPEN_ATOMIC.
> 
> Each test case runs with three server configurations: without
> FUSE_OPEN_ATOMIC, with it, and with it and FUSE_ATOMIC_O_TRUNC. Each
> test case runs in its own mount namespace, and skips below protocol
> 7.48 or when the system refuses /dev/fuse or the fuse mount.
> 
> Signed-off-by: Jimmy Zuber <jamz@amazon.com>
> ---
>  .../selftests/filesystems/fuse/.gitignore     |   1 +
>  .../selftests/filesystems/fuse/Makefile       |   3 +-
>  .../filesystems/fuse/atomic_open_test.c       | 920 ++++++++++++++++++
>  3 files changed, 923 insertions(+), 1 deletion(-)
>  create mode 100644 tools/testing/selftests/filesystems/fuse/atomic_open_test.c
> 
> diff --git a/tools/testing/selftests/filesystems/fuse/.gitignore b/tools/testing/selftests/filesystems/fuse/.gitignore
> index 7c787313e69b6..faac6d969ef94 100644
> --- a/tools/testing/selftests/filesystems/fuse/.gitignore
> +++ b/tools/testing/selftests/filesystems/fuse/.gitignore
> @@ -1,4 +1,5 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +atomic_open_test
>  fuse_mnt
>  fusectl_test
>  test_syncfs
> diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
> index e3ae3acff1139..8390d6019513b 100644
> --- a/tools/testing/selftests/filesystems/fuse/Makefile
> +++ b/tools/testing/selftests/filesystems/fuse/Makefile
> @@ -3,7 +3,7 @@
>  CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
>  
>  TEST_GEN_PROGS := fusectl_test test_syncfs
> -TEST_GEN_PROGS += write_extend_eof_test
> +TEST_GEN_PROGS += write_extend_eof_test atomic_open_test

Works, just a bit unusual for the style here to have it on the same line?

>  TEST_GEN_PROGS += fuse_acl_cache_test
>  TEST_GEN_PROGS += fuse_symlink_cache_test
>  TEST_GEN_PROGS += fuse_readdir_cache_test
> @@ -12,6 +12,7 @@ TEST_GEN_FILES := fuse_mnt
>  include ../../lib.mk
>  
>  $(OUTPUT)/write_extend_eof_test: LDLIBS += -lpthread
> +$(OUTPUT)/atomic_open_test: LDLIBS += -lpthread
>  
>  VAR_CFLAGS := $(shell pkg-config fuse3 --cflags 2>/dev/null)
>  ifeq ($(VAR_CFLAGS),)
> diff --git a/tools/testing/selftests/filesystems/fuse/atomic_open_test.c b/tools/testing/selftests/filesystems/fuse/atomic_open_test.c
> new file mode 100644
> index 0000000000000..51cdf685bf678
> --- /dev/null
> +++ b/tools/testing/selftests/filesystems/fuse/atomic_open_test.c
> @@ -0,0 +1,920 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Test the requests that open() sends with and without FUSE_OPEN_ATOMIC,
> + * against a raw /dev/fuse server.
> + *
> + * Requires root to mount fuse.
> + */
> +#define _GNU_SOURCE
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <grp.h>
> +#include <poll.h>
> +#include <pthread.h>
> +#include <sched.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <sys/mman.h>
> +#include <sys/mount.h>
> +#include <sys/stat.h>
> +#include <sys/syscall.h>
> +#include <sys/uio.h>
> +#include <sys/wait.h>
> +#include <linux/errno.h>
> +#include <linux/fuse.h>
> +#include <linux/openat2.h>
> +
> +#include "../../kselftest_harness.h"
> +
> +#define MAX_WRITE	(128 * 1024)
> +#define MAX_ENTRIES	16
> +#define NOBODY		65534
> +#define MNT		"/tmp/mnt"
> +
> +struct entry {
> +	uint64_t parent;
> +	char name[64];
> +	uint64_t nodeid;
> +	uint32_t mode;
> +	uint64_t size;
> +};
> +
> +/* Malformed FUSE_OPEN_ATOMIC replies for an existing regular file */
> +enum bad_reply {
> +	BAD_NONE,
> +	BAD_SHORT,		/* without fuse_open_out */
> +	BAD_ZERO_NODEID,
> +	BAD_ROOT_NODEID,
> +	BAD_PARTIAL_MASK,	/* without all of STATX_BASIC_STATS */
> +	BAD_CREATED,		/* FUSE_OPEN_ATOMIC_CREATED */
> +	BAD_EXCL,		/* opened for O_CREAT | O_EXCL */
> +	BAD_FLAG,		/* an undefined reply flag */
> +	BAD_RESERVED,		/* a nonzero reserved field */
> +	BAD_HONORED,		/* an atomic_flags bit not requested */
> +};
> +
> +/* Server state, shared with the server thread */
> +struct server {
> +	int fd;
> +	/* Written with a struct event for each FORGET and RELEASE */
> +	int event_pipe[2];
> +	int atomic, atomic_o_trunc;
> +	/* Protocol minor version of the kernel, from FUSE_INIT */
> +	uint32_t minor;
> +	struct entry ent[MAX_ENTRIES];
> +	int nent;
> +	int nr_lookup, nr_create, nr_open, nr_open_atomic, nr_setattr;
> +	int nr_release, nr_read, nr_enosys, nr_root_getattr;
> +	/* Requests that carried O_TRUNC */
> +	int nr_trunc;
> +	/* flags of the last FUSE_OPEN_ATOMIC */
> +	uint32_t open_flags;
> +	/* FUSE_OPEN_ATOMIC requests with other than the expected inputs */
> +	int nr_bad_request;
> +	/* FUSE_OPEN: -ENOSYS */
> +	int no_open;
> +	/* Reply -ENOENT for a missing name without O_CREAT */
> +	int enoent;
> +	/* Reply with only the entry for an existing file */
> +	int entry_only;
> +	/* Reply FUSE_OPEN_ATOMIC_CREATED for an existing file */
> +	int created_existing;
> +	enum bad_reply bad;
> +};
> +
> +struct event {
> +	uint32_t opcode;
> +	uint64_t nodeid;
> +};
> +
> +static void reply(int fd, uint64_t unique, int error, void *data, size_t len)
> +{
> +	struct fuse_out_header oh = {
> +		.len = sizeof(oh) + (data ? len : 0),
> +		.error = error,
> +		.unique = unique,
> +	};
> +	struct iovec iov[2] = { { &oh, sizeof(oh) }, { data, len } };
> +
> +	/* Errors here are teardown races (device closed on unmount) */
> +	if (writev(fd, iov, data ? 2 : 1) < 0)
> +		return;
> +}
> +
> +static void post_event(struct server *s, uint32_t opcode, uint64_t nodeid)
> +{
> +	struct event ev = { opcode, nodeid };
> +
> +	/* The test reads the pipe; a full pipe means nobody waits */
> +	if (write(s->event_pipe[1], &ev, sizeof(ev)) < 0)
> +		return;
> +}
> +
> +static struct entry *find_in(struct server *s, uint64_t parent,
> +			     const char *name)
> +{
> +	int i;
> +
> +	for (i = 0; i < s->nent; i++)
> +		if (s->ent[i].parent == parent && !strcmp(s->ent[i].name, name))
> +			return &s->ent[i];
> +	return NULL;
> +}
> +
> +static struct entry *find_node(struct server *s, uint64_t nodeid)
> +{
> +	int i;
> +
> +	for (i = 0; i < s->nent; i++)
> +		if (s->ent[i].nodeid == nodeid)
> +			return &s->ent[i];
> +	return NULL;
> +}
> +
> +static struct entry *add_in(struct server *s, uint64_t parent,
> +			    const char *name, uint32_t mode)
> +{
> +	struct entry *e = &s->ent[s->nent];
> +
> +	if (s->nent >= MAX_ENTRIES)
> +		return NULL;
> +	e->parent = parent;
> +	snprintf(e->name, sizeof(e->name), "%.63s", name);
> +	e->nodeid = FUSE_ROOT_ID + 1 + s->nent++;
> +	e->mode = mode;
> +	return e;
> +}
> +
> +static void fill_attr(struct fuse_attr *attr, struct entry *e)
> +{
> +	attr->ino = e->nodeid;
> +	attr->mode = e->mode;
> +	attr->nlink = S_ISDIR(e->mode) ? 2 : 1;
> +	attr->size = e->size;
> +	attr->blksize = 4096;
> +}
> +
> +/* A NULL entry is a negative entry, cached like a found one */
> +static void fill_entry(struct fuse_entry_out *out, struct entry *e)
> +{
> +	memset(out, 0, sizeof(*out));
> +	out->entry_valid = 3600;
> +	if (!e)
> +		return;
> +	out->nodeid = e->nodeid;
> +	out->attr_valid = 3600;
> +	fill_attr(&out->attr, e);
> +}
> +
> +static void fill_open_atomic(struct fuse_open_atomic_out *out,
> +			     struct entry *e)
> +{
> +	memset(out, 0, sizeof(*out));
> +	out->entry_valid = 3600;
> +	if (!e)
> +		return;
> +	out->nodeid = e->nodeid;
> +	out->attr_valid = 3600;
> +	out->stat.mask = STATX_BASIC_STATS;
> +	out->stat.ino = e->nodeid;
> +	out->stat.mode = e->mode;
> +	out->stat.nlink = S_ISDIR(e->mode) ? 2 : 1;
> +	out->stat.size = e->size;
> +	out->stat.blksize = 4096;
> +}
> +
> +static void do_create(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_create_in *in = (void *)(ih + 1);
> +	const char *name = (char *)(in + 1);
> +	struct entry *e = find_in(s, ih->nodeid, name);
> +	struct {
> +		struct fuse_entry_out entry;
> +		struct fuse_open_out open;
> +	} out = {0};
> +
> +	s->nr_create++;
> +	if (e && (in->flags & O_EXCL))
> +		return reply(s->fd, ih->unique, -EEXIST, NULL, 0);
> +	if (!e)
> +		e = add_in(s, ih->nodeid, name, S_IFREG | in->mode);
> +	if (!e)
> +		return reply(s->fd, ih->unique, -ENOSPC, NULL, 0);
> +	fill_entry(&out.entry, e);
> +	reply(s->fd, ih->unique, 0, &out, sizeof(out));
> +}
> +
> +static void do_open_atomic(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_open_atomic_in *in = (void *)(ih + 1);
> +	const char *name = (char *)(in + 1);
> +	struct entry *e = find_in(s, ih->nodeid, name);
> +	struct fuse_open_atomic_out out;
> +	size_t len = sizeof(out);
> +	int excl = (in->flags & O_CREAT) && (in->flags & O_EXCL);
> +
> +	if (!s->atomic) {
> +		s->nr_enosys++;
> +		return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
> +	}
> +	s->nr_open_atomic++;
> +	s->open_flags = in->flags;
> +	s->nr_bad_request += in->open_flags || in->atomic_flags ||
> +			     in->reserved[0] || in->reserved[1] ||
> +			     in->sx_mask != STATX_BASIC_STATS;
> +	if (in->flags & O_TRUNC)
> +		s->nr_trunc++;
> +	if (e && excl && s->bad != BAD_EXCL)
> +		return reply(s->fd, ih->unique, -EEXIST, NULL, 0);
> +	if (!e && (in->flags & O_CREAT)) {
> +		e = add_in(s, ih->nodeid, name, S_IFREG | in->mode);
> +		if (!e)
> +			return reply(s->fd, ih->unique, -ENOSPC, NULL, 0);
> +		fill_open_atomic(&out, e);
> +		out.flags = FUSE_OPEN_ATOMIC_OPENED | FUSE_OPEN_ATOMIC_CREATED;
> +	} else {
> +		fill_open_atomic(&out, e);
> +		if (!e && s->enoent)
> +			return reply(s->fd, ih->unique, -ENOENT, NULL, 0);
> +		if (!e || !S_ISREG(e->mode) || s->entry_only)
> +			return reply(s->fd, ih->unique, 0, &out, len);
> +		out.flags = FUSE_OPEN_ATOMIC_OPENED;
> +		if (s->created_existing || s->bad == BAD_CREATED)
> +			out.flags |= FUSE_OPEN_ATOMIC_CREATED;
> +	}
> +	if (s->bad == BAD_SHORT)
> +		len = offsetof(struct fuse_open_atomic_out, open);
> +	if (s->bad == BAD_ZERO_NODEID)
> +		out.nodeid = 0;
> +	if (s->bad == BAD_ROOT_NODEID)
> +		out.nodeid = FUSE_ROOT_ID;
> +	if (s->bad == BAD_HONORED)
> +		out.atomic_flags = 1;
> +	if (s->bad == BAD_RESERVED)
> +		out.reserved = 1;
> +	if (s->bad == BAD_FLAG)
> +		out.flags |= 1u << 31;
> +	if (s->bad == BAD_PARTIAL_MASK)
> +		out.stat.mask = STATX_TYPE | STATX_MODE;
> +	reply(s->fd, ih->unique, 0, &out, len);
> +}
> +
> +static void do_init(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_init_in *in = (void *)(ih + 1);
> +	struct fuse_init_out out = {0};
> +
> +	s->minor = in->minor;
> +	out.major = FUSE_KERNEL_VERSION;
> +	out.minor = in->minor < FUSE_KERNEL_MINOR_VERSION ?
> +		    in->minor : FUSE_KERNEL_MINOR_VERSION;
> +	out.max_readahead = in->max_readahead;
> +	out.max_write = MAX_WRITE;
> +	out.max_background = 16;
> +	out.congestion_threshold = 12;
> +	if (s->atomic_o_trunc)
> +		out.flags = FUSE_ATOMIC_O_TRUNC;
> +	reply(s->fd, ih->unique, 0, &out, sizeof(out));
> +}
> +
> +/* GETATTR and SETATTR; a size in SETATTR truncates */
> +static void do_attr(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_setattr_in *in = (void *)(ih + 1);
> +	struct entry *e = find_node(s, ih->nodeid);
> +	struct fuse_attr_out out = {
> +		.attr_valid = 3600,
> +		.attr = { .ino = FUSE_ROOT_ID, .mode = S_IFDIR | 0777,
> +			  .nlink = 2 },
> +	};
> +
> +	if (ih->opcode == FUSE_GETATTR && ih->nodeid == FUSE_ROOT_ID)
> +		s->nr_root_getattr++;
> +	if (ih->opcode == FUSE_SETATTR) {
> +		s->nr_setattr++;
> +		if (e && (in->valid & FATTR_SIZE))
> +			e->size = in->size;
> +	}
> +	if (e) {
> +		memset(&out.attr, 0, sizeof(out.attr));
> +		fill_attr(&out.attr, e);
> +	}
> +	reply(s->fd, ih->unique, 0, &out, sizeof(out));
> +}
> +
> +static void do_read(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_read_in *in = (void *)(ih + 1);
> +	struct entry *e = find_node(s, ih->nodeid);
> +	static char data[MAX_WRITE];
> +	size_t len = 0;
> +
> +	s->nr_read++;
> +	if (e && in->offset < e->size)
> +		len = e->size - in->offset;
> +	if (len > in->size)
> +		len = in->size;
> +	reply(s->fd, ih->unique, 0, data, len);
> +}
> +
> +static void handle(struct server *s, struct fuse_in_header *ih)
> +{
> +	struct fuse_open_in *open_in = (void *)(ih + 1);
> +	struct fuse_batch_forget_in *forget_in = (void *)(ih + 1);
> +	struct fuse_forget_one *one = (void *)(forget_in + 1);
> +	struct fuse_entry_out entry;
> +	struct fuse_open_out open = {0};
> +	uint32_t i;
> +
> +	switch (ih->opcode) {
> +	case FUSE_INIT:
> +		return do_init(s, ih);
> +	case FUSE_GETATTR:
> +	case FUSE_SETATTR:
> +		return do_attr(s, ih);
> +	case FUSE_LOOKUP:
> +		s->nr_lookup++;
> +		if (s->enoent && !find_in(s, ih->nodeid, (char *)(ih + 1)))
> +			return reply(s->fd, ih->unique, -ENOENT, NULL, 0);
> +		fill_entry(&entry, find_in(s, ih->nodeid, (char *)(ih + 1)));
> +		return reply(s->fd, ih->unique, 0, &entry, sizeof(entry));
> +	case FUSE_CREATE:
> +		return do_create(s, ih);
> +	case FUSE_OPEN_ATOMIC:
> +		return do_open_atomic(s, ih);
> +	case FUSE_OPEN:
> +		s->nr_open++;
> +		if (s->no_open)
> +			return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
> +		if (open_in->flags & O_TRUNC) {
> +			s->nr_trunc++;
> +			find_node(s, ih->nodeid)->size = 0;
> +		}
> +		return reply(s->fd, ih->unique, 0, &open, sizeof(open));
> +	case FUSE_OPENDIR:
> +		return reply(s->fd, ih->unique, 0, &open, sizeof(open));
> +	case FUSE_READ:
> +		return do_read(s, ih);
> +	case FUSE_RELEASE:
> +		s->nr_release++;
> +		post_event(s, FUSE_RELEASE, ih->nodeid);
> +		return reply(s->fd, ih->unique, 0, NULL, 0);
> +	case FUSE_FLUSH:
> +	case FUSE_RELEASEDIR:
> +		return reply(s->fd, ih->unique, 0, NULL, 0);
> +	case FUSE_FORGET:
> +		return post_event(s, FUSE_FORGET, ih->nodeid);
> +	case FUSE_BATCH_FORGET:
> +		for (i = 0; i < forget_in->count; i++)
> +			post_event(s, FUSE_FORGET, one[i].nodeid);
> +		return;
> +	default:
> +		return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
> +	}
> +}
> +
> +static void *server_thread(void *arg)
> +{
> +	struct server *s = arg;
> +	static char buf[MAX_WRITE + 4096];
> +
> +	for (;;) {
> +		ssize_t n = read(s->fd, buf, sizeof(buf));
> +
> +		if (n < 0 && (errno == EINTR || errno == EAGAIN))
> +			continue;
> +		if (n < 0)
> +			return NULL;	/* device closed on unmount */
> +		if (n >= (ssize_t)sizeof(struct fuse_in_header))
> +			handle(s, (struct fuse_in_header *)buf);
> +	}
> +}
> +
> +FIXTURE(fuse)
> +{
> +	struct server *srv;
> +	int nobody;
> +};
> +
> +FIXTURE_VARIANT(fuse)
> +{
> +	int atomic;
> +	int atomic_o_trunc;
> +};
> +
> +FIXTURE_VARIANT_ADD(fuse, atomic)
> +{
> +	.atomic = 1,
> +};
> +
> +FIXTURE_VARIANT_ADD(fuse, atomic_trunc)
> +{
> +	.atomic = 1,
> +	.atomic_o_trunc = 1,
> +};
> +
> +FIXTURE_VARIANT_ADD(fuse, plain)
> +{
> +	.atomic = 0,
> +};
> +
> +static int become_nobody(void)
> +{
> +	return setgroups(0, NULL) || setgid(NOBODY) || setuid(NOBODY);
> +}
> +
> +static bool can_become_nobody(void)
> +{
> +	int status;
> +	pid_t pid = fork();
> +
> +	if (pid == 0)
> +		_exit(become_nobody());
> +	return pid > 0 && waitpid(pid, &status, 0) == pid &&
> +	       WIFEXITED(status) && !WEXITSTATUS(status);
> +}
> +
> +/*
> + * Each test runs in its own process and mount namespace: the mount, the
> + * server thread and its device go away when the test exits.
> + */
> +FIXTURE_SETUP(fuse)
> +{
> +	struct server *s;
> +	char opts[128];
> +	struct stat st;
> +	pthread_t t;
> +	int err;
> +
> +	if (geteuid() != 0)
> +		SKIP(return, "need root to mount fuse");
> +	if (unshare(CLONE_NEWNS) ||
> +	    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL))
> +		SKIP(return, "no private mount namespace: %s", strerror(errno));
> +	if (mount("tmpfs", "/tmp", "tmpfs", 0, NULL))
> +		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
> +	self->nobody = can_become_nobody();
> +
> +	s = mmap(NULL, sizeof(*s), PROT_READ | PROT_WRITE,
> +		 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
> +	ASSERT_NE(MAP_FAILED, s);
> +	self->srv = s;
> +	ASSERT_EQ(0, pipe(s->event_pipe));
> +	ASSERT_EQ(0, fcntl(s->event_pipe[1], F_SETFL, O_NONBLOCK));
> +	s->atomic = variant->atomic;
> +	s->atomic_o_trunc = variant->atomic_o_trunc;
> +	add_in(s, FUSE_ROOT_ID, "ro", S_IFREG | 0444);
> +	add_in(s, FUSE_ROOT_ID, "rw", S_IFREG | 0644);
> +	add_in(s, FUSE_ROOT_ID, "dir", S_IFDIR | 0755);
> +
> +	s->fd = open("/dev/fuse", O_RDWR);
> +	err = errno;
> +	if (s->fd < 0) {
> +		ASSERT_TRUE(err == ENOENT || err == ENODEV || err == ENXIO ||
> +			    err == EACCES || err == EPERM);
> +		SKIP(return, "cannot open /dev/fuse: %s", strerror(err));
> +	}
> +	ASSERT_EQ(0, mkdir(MNT, 0755));
> +	snprintf(opts, sizeof(opts),
> +		 "fd=%d,rootmode=40000,user_id=0,group_id=0,default_permissions,allow_other",
> +		 s->fd);
> +	if (mount("fuse", MNT, "fuse", 0, opts)) {
> +		err = errno;
> +		ASSERT_TRUE(err == EPERM || err == EACCES || err == ENODEV);
> +		SKIP(return, "cannot mount fuse: %s", strerror(err));
> +	}
> +	ASSERT_EQ(0, pthread_create(&t, NULL, server_thread, s));
> +	pthread_detach(t);
> +	/* Wait for FUSE_INIT: the root GETATTR is queued behind it */
> +	ASSERT_EQ(0, stat(MNT, &st));
> +	if (s->minor < 48)
> +		SKIP(return, "kernel without FUSE_OPEN_ATOMIC (protocol 7.48)");
> +}
> +
> +FIXTURE_TEARDOWN(fuse)
> +{
> +	EXPECT_EQ(0, self->srv->nr_bad_request);
> +	/* MNT_FORCE aborts the connection, so open files close at exit */
> +	umount2(MNT, MNT_FORCE);
> +}
> +
> +/* Open @name as an unprivileged user and return the errno, or 0 */
> +static int open_as_nobody(struct __test_metadata *_metadata,
> +			  const char *name, int flags)
> +{
> +	char path[128];
> +	int status, fd;
> +	pid_t pid;
> +
> +	snprintf(path, sizeof(path), MNT "/%s", name);
> +	pid = fork();
> +	ASSERT_GE(pid, 0);
> +	if (pid == 0) {
> +		if (become_nobody())
> +			_exit(255);
> +		fd = open(path, flags, 0644);
> +		_exit(fd < 0 ? errno : 0);
> +	}
> +	ASSERT_EQ(pid, waitpid(pid, &status, 0));
> +	ASSERT_TRUE(WIFEXITED(status));
> +	ASSERT_NE(255, WEXITSTATUS(status));
> +	return WEXITSTATUS(status);
> +}
> +
> +static int open_at(const char *name, int flags)
> +{
> +	char path[128];
> +
> +	snprintf(path, sizeof(path), MNT "/%s", name);
> +	return open(path, flags, 0644);
> +}
> +
> +static void open_close(struct __test_metadata *_metadata, const char *name,
> +		       int flags)
> +{
> +	int fd = open_at(name, flags);
> +
> +	ASSERT_GE(fd, 0);
> +	close(fd);
> +}
> +
> +static uint64_t nodeid(struct server *s, const char *name)
> +{
> +	return find_in(s, FUSE_ROOT_ID, name)->nodeid;
> +}
> +
> +/* Wait up to ten seconds for the server to receive @opcode for @node */
> +static void wait_event(struct __test_metadata *_metadata, struct server *s,
> +		       uint32_t opcode, uint64_t node)
> +{
> +	struct pollfd pfd = { .fd = s->event_pipe[0], .events = POLLIN };
> +	struct event ev;
> +
> +	do {
> +		ASSERT_EQ(1, poll(&pfd, 1, 10000))
> +			TH_LOG("no opcode %u for nodeid %llu", opcode,
> +			       (unsigned long long)node);
> +		ASSERT_EQ(sizeof(ev), read(s->event_pipe[0], &ev, sizeof(ev)));
> +	} while (ev.opcode != opcode || ev.nodeid != node);
> +}
> +
> +/* Drop the dentry of @name, as the server can at any time */
> +static void inval_entry(struct __test_metadata *_metadata, struct server *s,
> +			const char *name)
> +{
> +	struct fuse_notify_inval_entry_out out = {
> +		.parent = FUSE_ROOT_ID,
> +		.namelen = strlen(name),
> +	};
> +	struct fuse_out_header oh = {
> +		.len = sizeof(oh) + sizeof(out) + out.namelen + 1,
> +		.error = FUSE_NOTIFY_INVAL_ENTRY,
> +	};
> +	struct iovec iov[3] = {
> +		{ &oh, sizeof(oh) },
> +		{ &out, sizeof(out) },
> +		{ (void *)name, out.namelen + 1 },
> +	};
> +
> +	ASSERT_EQ(oh.len, writev(s->fd, iov, 3));
> +}
> +
> +/*
> + * Read "rw" into the page cache through a file that stays open as @fd,
> + * and drop its dentry.
> + */
> +static void cache_rw(struct __test_metadata *_metadata, struct server *s,
> +		     int *fd)
> +{
> +	char buf[16];
> +
> +	find_in(s, FUSE_ROOT_ID, "rw")->size = 4096;
> +	*fd = open_at("rw", O_RDONLY);
> +	ASSERT_GE(*fd, 0);
> +	ASSERT_EQ(sizeof(buf), pread(*fd, buf, sizeof(buf), 0));
> +	inval_entry(_metadata, s, "rw");
> +}
> +
> +/* Read "rw" through @fd again, and return the number of FUSE_READs */
> +static int reread_rw(struct server *s, int fd)
> +{
> +	char buf[16];
> +	ssize_t n = pread(fd, buf, sizeof(buf), 0);
> +
> +	close(fd);
> +	return n == sizeof(buf) ? s->nr_read : -1;
> +}
> +
> +TEST_F(fuse, create_new)
> +{
> +	open_close(_metadata, "a", O_CREAT | O_WRONLY);
> +	open_close(_metadata, "b", O_CREAT | O_EXCL | O_WRONLY);
> +
> +	EXPECT_EQ(0, self->srv->nr_open);
> +	EXPECT_EQ(variant->atomic ? 2 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_lookup);
> +	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_create);
> +}
> +
> +TEST_F(fuse, create_negative)
> +{
> +	struct stat st;
> +
> +	/* O_CREAT on a cached negative dentry */
> +	ASSERT_EQ(-1, stat(MNT "/a", &st));
> +	open_close(_metadata, "a", O_CREAT | O_WRONLY);
> +	ASSERT_EQ(0, stat(MNT "/a", &st));
> +	EXPECT_EQ(1, self->srv->nr_lookup);
> +	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_create);
> +}
> +
> +TEST_F(fuse, create_rejected)
> +{
> +	struct stat st;
> +	int getattr;
> +
> +	/* The server created the name of a rejected reply */
> +	if (!variant->atomic)
> +		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
> +	ASSERT_EQ(-1, stat(MNT "/a", &st));
> +	self->srv->bad = BAD_FLAG;
> +	ASSERT_EQ(-1, open_at("a", O_CREAT | O_WRONLY));
> +	EXPECT_EQ(EIO, errno);
> +	/* The kernel refetches the name and the directory attributes */
> +	getattr = self->srv->nr_root_getattr;
> +	ASSERT_EQ(0, stat(MNT, &st));
> +	EXPECT_EQ(getattr + 1, self->srv->nr_root_getattr);
> +	ASSERT_EQ(0, stat(MNT "/a", &st));
> +	EXPECT_EQ(2, self->srv->nr_lookup);
> +}
> +
> +TEST_F(fuse, create_existing)
> +{
> +	if (!self->nobody)
> +		SKIP(return, "cannot switch to uid %d", NOBODY);
> +	ASSERT_EQ(-1, open_at("ro", O_CREAT | O_EXCL | O_WRONLY));
> +	EXPECT_EQ(EEXIST, errno);
> +	/* may_open() runs after the reply, and fput() releases the file */
> +	EXPECT_EQ(EACCES, open_as_nobody(_metadata, "ro", O_CREAT | O_RDWR));
> +	if (variant->atomic)
> +		wait_event(_metadata, self->srv, FUSE_RELEASE,
> +			   nodeid(self->srv, "ro"));
> +	EXPECT_EQ(0, self->srv->nr_create);
> +}
> +
> +TEST_F(fuse, read_only)
> +{
> +	ASSERT_EQ(0, mount(NULL, MNT, NULL,
> +			   MS_REMOUNT | MS_BIND | MS_RDONLY, NULL));
> +	/* An existing name gives EEXIST, not EROFS */
> +	ASSERT_EQ(-1, open_at("rw", O_CREAT | O_EXCL | O_WRONLY));
> +	EXPECT_EQ(EEXIST, errno);
> +	ASSERT_EQ(-1, open_at("ro", O_RDONLY | O_TRUNC));
> +	EXPECT_EQ(EROFS, errno);
> +
> +	EXPECT_EQ(0, self->srv->nr_create);
> +	if (variant->atomic_o_trunc) {
> +		EXPECT_EQ(0, self->srv->nr_open_atomic);
> +		EXPECT_EQ(2, self->srv->nr_lookup);
> +	} else {
> +		EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
> +		EXPECT_EQ(variant->atomic ? 1 : 2, self->srv->nr_lookup);
> +	}
> +}
> +
> +TEST_F(fuse, open_existing)
> +{
> +	if (!self->nobody)
> +		SKIP(return, "cannot switch to uid %d", NOBODY);
> +	/* may_open() runs after the reply, and fput() releases the file */
> +	EXPECT_EQ(EACCES, open_as_nobody(_metadata, "ro", O_RDWR));
> +	if (variant->atomic)
> +		wait_event(_metadata, self->srv, FUSE_RELEASE,
> +			   nodeid(self->srv, "ro"));
> +	open_close(_metadata, "rw", O_RDONLY);
> +	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
> +	EXPECT_EQ(ENOENT, errno);
> +	/* A zero nodeid is cached like a negative LOOKUP */
> +	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
> +	EXPECT_EQ(ENOENT, errno);
> +
> +	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_open);
> +	EXPECT_EQ(variant->atomic ? 3 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 0 : 3, self->srv->nr_lookup);
> +}
> +
> +TEST_F(fuse, open_enoent)
> +{
> +	struct stat st;
> +
> +	/* -ENOENT gives what FUSE_LOOKUP gives: no negative dentry cached */
> +	self->srv->enoent = 1;
> +	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
> +	EXPECT_EQ(ENOENT, errno);
> +	ASSERT_EQ(-1, stat(MNT "/missing", &st));
> +	EXPECT_EQ(ENOENT, errno);
> +	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 1 : 2, self->srv->nr_lookup);
> +}
> +
> +TEST_F(fuse, open_trunc)
> +{
> +	open_close(_metadata, "rw", O_WRONLY | O_TRUNC);
> +	/* As a shell "> ro" */
> +	open_close(_metadata, "ro", O_CREAT | O_TRUNC | O_WRONLY);
> +
> +	EXPECT_EQ(0, self->srv->nr_create);
> +	if (variant->atomic && !variant->atomic_o_trunc) {
> +		/* The server opens the file and SETATTR truncates it */
> +		EXPECT_EQ(2, self->srv->nr_open_atomic);
> +		EXPECT_EQ(0, self->srv->nr_lookup);
> +		EXPECT_EQ(0, self->srv->nr_open);
> +		EXPECT_EQ(0, self->srv->nr_trunc);
> +		EXPECT_EQ(2, self->srv->nr_setattr);
> +	} else {
> +		/* FUSE_OPEN truncates with FUSE_ATOMIC_O_TRUNC, after LOOKUP */
> +		EXPECT_EQ(0, self->srv->nr_open_atomic);
> +		EXPECT_EQ(2, self->srv->nr_lookup);
> +		EXPECT_EQ(2, self->srv->nr_open);
> +		EXPECT_EQ(variant->atomic_o_trunc ? 2 : 0, self->srv->nr_trunc);
> +		EXPECT_EQ(variant->atomic_o_trunc ? 0 : 2,
> +			  self->srv->nr_setattr);
> +	}
> +}
> +
> +TEST_F(fuse, open_directory)
> +{
> +	/* The server returns the entry only, and the VFS opens it */
> +	open_close(_metadata, "dir", O_RDONLY);
> +	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_lookup);
> +}
> +
> +TEST_F(fuse, open_o_directory)
> +{
> +	/* For O_DIRECTORY the kernel sends FUSE_LOOKUP */
> +	open_close(_metadata, "dir", O_RDONLY | O_DIRECTORY);
> +	ASSERT_EQ(-1, open_at("rw", O_RDONLY | O_DIRECTORY));
> +	EXPECT_EQ(ENOTDIR, errno);
> +	EXPECT_EQ(0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(2, self->srv->nr_lookup);
> +	EXPECT_EQ(0, self->srv->nr_open);
> +}
> +
> +TEST_F(fuse, open_entry_only)
> +{
> +	/* The server returns the entry only; FUSE_OPEN opens the file */
> +	self->srv->entry_only = 1;
> +	open_close(_metadata, "rw", O_RDONLY);
> +	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_lookup);
> +	EXPECT_EQ(1, self->srv->nr_open);
> +}
> +
> +TEST_F(fuse, open_regular)
> +{
> +	struct open_how how = { .flags = O_RDONLY | OPENAT2_REGULAR };
> +	uint32_t flags;
> +	int fd;
> +
> +	/* OPENAT2_REGULAR is not part of the request */
> +	if (!variant->atomic)
> +		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
> +	fd = syscall(__NR_openat2, AT_FDCWD, MNT "/rw", &how, sizeof(how));
> +	if (fd < 0 && (errno == EINVAL || errno == ENOSYS) &&
> +	    !self->srv->nr_open_atomic)
> +		SKIP(return, "openat2 without OPENAT2_REGULAR");
> +	ASSERT_GE(fd, 0);
> +	close(fd);
> +	flags = self->srv->open_flags;
> +	inval_entry(_metadata, self->srv, "rw");
> +	open_close(_metadata, "rw", O_RDONLY);
> +	EXPECT_EQ(self->srv->open_flags, flags);
> +	EXPECT_EQ(2, self->srv->nr_open_atomic);
> +	/* The VFS refuses a directory */
> +	fd = syscall(__NR_openat2, AT_FDCWD, MNT "/dir", &how, sizeof(how));
> +	if (fd >= 0)
> +		close(fd);
> +	EXPECT_EQ(-1, fd);
> +	EXPECT_EQ(EFTYPE, errno);
> +	EXPECT_EQ(3, self->srv->nr_open_atomic);
> +}
> +
> +TEST_F(fuse, open_drops_cache)
> +{
> +	int fd;
> +
> +	cache_rw(_metadata, self->srv, &fd);
> +	/* An open without FOPEN_KEEP_CACHE drops the cached pages */
> +	open_close(_metadata, "rw", O_RDONLY);
> +	EXPECT_EQ(2, reread_rw(self->srv, fd));
> +	/* Each open is one FUSE_OPEN_ATOMIC, or FUSE_LOOKUP and FUSE_OPEN */
> +	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_open);
> +	EXPECT_EQ(variant->atomic ? 2 : 0, self->srv->nr_open_atomic);
> +}
> +
> +TEST_F(fuse, create_drops_cache)
> +{
> +	int fd;
> +
> +	cache_rw(_metadata, self->srv, &fd);
> +	self->srv->created_existing = 1;
> +	open_close(_metadata, "rw", O_CREAT | O_RDWR);
> +	EXPECT_EQ(2, reread_rw(self->srv, fd));
> +}
> +
> +TEST_F(fuse, bad_replies)
> +{
> +	/* A parsed reply with a nonzero nodeid takes a lookup reference */
> +	enum { NONE, RW, ROOT };
> +	static const struct {
> +		enum bad_reply bad;
> +		int flags;
> +		int release;
> +		int forget;
> +	} cases[] = {
> +		{ BAD_SHORT, O_RDONLY, 0, NONE },
> +		{ BAD_ZERO_NODEID, O_RDONLY, 1, NONE },
> +		{ BAD_ROOT_NODEID, O_RDONLY, 1, ROOT },
> +		{ BAD_PARTIAL_MASK, O_RDONLY, 1, RW },
> +		{ BAD_CREATED, O_RDONLY, 1, RW },
> +		{ BAD_EXCL, O_CREAT | O_EXCL | O_WRONLY, 1, RW },
> +		{ BAD_FLAG, O_RDONLY, 1, RW },
> +		{ BAD_RESERVED, O_RDONLY, 1, RW },
> +		{ BAD_HONORED, O_RDONLY, 1, RW },
> +	};
> +	uint64_t forget[] = { 0, nodeid(self->srv, "rw"), FUSE_ROOT_ID };
> +	int i, released = 0;
> +
> +	if (!variant->atomic)
> +		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		self->srv->bad = cases[i].bad;
> +		ASSERT_EQ(-1, open_at("rw", cases[i].flags));
> +		EXPECT_EQ(EIO, errno);
> +		released += cases[i].release;
> +		EXPECT_EQ(released, self->srv->nr_release)
> +			TH_LOG("bad reply %d", cases[i].bad);
> +	}
> +	/* FORGETs arrive in the order of the replies */
> +	for (i = 0; i < ARRAY_SIZE(cases); i++)
> +		if (cases[i].forget != NONE)
> +			wait_event(_metadata, self->srv, FUSE_FORGET,
> +				   forget[cases[i].forget]);
> +}
> +
> +TEST_F(fuse, open_atomic_enosys)
> +{
> +	/* After -ENOSYS the kernel sends FUSE_LOOKUP */
> +	if (variant->atomic)
> +		SKIP(return, "the server implements FUSE_OPEN_ATOMIC");
> +	open_close(_metadata, "rw", O_RDONLY);
> +	open_close(_metadata, "a", O_CREAT | O_WRONLY);
> +
> +	EXPECT_EQ(1, self->srv->nr_enosys);
> +	EXPECT_EQ(0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(2, self->srv->nr_lookup);
> +	EXPECT_EQ(1, self->srv->nr_open);
> +	EXPECT_EQ(1, self->srv->nr_create);
> +}
> +
> +TEST_F(fuse, no_open_mode)
> +{
> +	struct stat st;
> +
> +	/* FUSE_OPEN gets -ENOSYS */
> +	self->srv->no_open = 1;
> +	ASSERT_EQ(0, stat(MNT "/rw", &st));
> +	open_close(_metadata, "rw", O_RDONLY);
> +	/* Names not in the dcache take FUSE_LOOKUP and FUSE_CREATE */
> +	open_close(_metadata, "ro", O_RDONLY);
> +	open_close(_metadata, "a", O_CREAT | O_WRONLY);
> +
> +	EXPECT_EQ(0, self->srv->nr_enosys);
> +	EXPECT_EQ(0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(1, self->srv->nr_open);
> +	EXPECT_EQ(3, self->srv->nr_lookup);
> +	EXPECT_EQ(1, self->srv->nr_create);
> +}
> +
> +TEST_F(fuse, name_too_long)
> +{
> +	char path[1200];

Given Christian recently found issues for readdir and long names, maybe
4095 characters?

> +	int len;
> +
> +	/* Longer than the 1024 byte limit of a server without FUSE_MAX_PAGES */
> +	len = snprintf(path, sizeof(path), MNT "/");
> +	memset(path + len, 'x', 1100);
> +	path[len + 1100] = '\0';
> +	ASSERT_EQ(-1, open(path, O_CREAT | O_WRONLY, 0644));
> +	EXPECT_EQ(ENAMETOOLONG, errno);
> +	EXPECT_EQ(0, self->srv->nr_enosys);
> +	EXPECT_EQ(0, self->srv->nr_open_atomic);
> +	EXPECT_EQ(0, self->srv->nr_create);
> +}
> +
> +TEST_HARNESS_MAIN

I think at some point we should probably create a generic framework
server or server_common.c that already does most of the fuse init/mount
functionality - for sure not for this series.

LGTM.

Reviewed-by: Bernd Schubert <bernd@bsbernd.com>

