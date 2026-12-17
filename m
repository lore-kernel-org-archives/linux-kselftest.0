Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547973;
	b=xh9SZ8iSgnjnCLLVeJx9/BridUyZ1iOHeTuYGA5x2G3JGQZOxV0ALSYIVDXS/TaaQoex
	 K4vwdRdt2VdI3gAOElohQPYHi6CvZp3sVMEo+cSobkaACm3FySXb95FqPWcdPM6MruYpV
	 vXz6zTxWHvcSWoZWu2jK2Asv2SS1sNWSk4LBKHDGLgeK46gwMDjHwhRhqrM8E43SszqUd
	 yln6kAaFpJQstje+0Q95XI8thbeGm4frdgJPpXDKSQdnE0Zi/8HO5jREmOlC4zv1Wo5Mb
	 xkoHy893V3Fw0IATnveKrYPPn2RusXNWyJ6x/uOxBMfrwrcp8vYxwUakLdkHN+T2jnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547973;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z+FOApFvT424964LPipfF5CtVTDGloY19lUz3oLl28A=;
	b=ozQ9KdGPfwRFD5Vreo9H6IcrfJCHbzH1nXiTaj5M0jNsgIEDMVPbx79CDqd9JfiUg2bL
	 +AuOhWCxdeJ4RTisrhyPI00jlx0ToM5DESbpMgfnVkATz5JqxgXTE0LdfNKFB88f+WkCS
	 Ic6hRNg82MlZuZKqwtzSrhg+0PCog96NCu1a5m8g8qiS2IkK1gNFIJTptps3bWIoQOwjD
	 QSR9xXRCnggfEr8fjKYivIY/6BTkQpvs9ZHu1o24a4JUPv9yZCspsJYhcQVlCyEY2LwIH
	 yv70gW2jesH3MY41GAPNVt+HhWAyGEB+BOGHAmjyOM/lr6l/PYSt8kkmKoGSKqDKqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LsNYZlP/";
	arc=none smtp.remote-ip=91.218.175.175
Received: from mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A97F606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A97F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LsNYZlP/
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tuDXS9aaiM27KRnCduSVPMtrFUhDbb+Mq0AfCCduMaY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797547970; v=1; x=1798152770;
 b=LsNYZlP/EygqrZ67TgStDa2kAgIe9LROkk8QvlkWnCKirh9MHg80iBXEp+MQuyR86O8oFW/Q
 UuAgVky5qgfG81TpPjZked3RNWAUp9uZAKs8bVfFj0rt/+FHUKBA14gAmCmNC/DjrnfOqZJBZY8
 uDBY3bM8fkgTqZY6psSRvKig=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbb7e2f941fe73e3;
	Thu, 17 Dec 2026 22:52:49 +0000
X-Mizu-Trace-ID: bbb7e2f941fe73e3
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hui Su <sh_def@163.com>,
	Amery Hung <ameryhung@gmail.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 0/4] bpftool: Make per-cgroup struct_ops visible
Date: Fri, 18 Dec 2026 06:51:00 +0800
Message-ID: <20261217225220.14115-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

Since we support per-cgroup struct_ops (e.g. bpf_tcp_ops), we still have
no way to see where they are attached from bpftool. This series makes
three commands show it:

  bpftool struct_ops show
  bpftool cgroup show
  bpftool cgroup tree

bpf_tcp_ops is only the first user, more per-cgroup struct_ops are
expected (e.g. from mm). Nothing here is specific to bpf_tcp_ops,
so a new type shows up without touching bpftool again.

Patch 1 makes "struct_ops show" print the cgroups a struct_ops is
attached to.
Patch 2 lets BPF_PROG_QUERY return all struct_ops attached to a cgroup
when no type_id is given.
Patch 3 adds a selftest for patch 2.
Patch 4 makes "cgroup show" and "cgroup tree" list the attached
struct_ops.

v2 -> v3:
  - Patch 4: reuse the prog show path and open the map read-only (Alexei)
v2: https://lore.kernel.org/bpf/20261217015817.189369-1-jiayuan.chen@linux.dev/
v1 -> v2:
  - address the issues Sashiko reported
v1: https://lore.kernel.org/bpf/20261215101923.12874-1-jiayuan.chen@linux.dev/

Jiayuan Chen (4):
  bpftool: Show the cgroups a struct_ops is attached to
  bpf: Allow querying all struct_ops attached to a cgroup
  selftests/bpf: Test cgroup struct_ops query without type_id
  bpftool: Show struct_ops attached to a cgroup

 kernel/bpf/cgroup.c                           |  20 +++-
 .../bpftool/Documentation/bpftool-cgroup.rst  |   4 +
 .../Documentation/bpftool-struct_ops.rst      |   3 +-
 tools/bpf/bpftool/cgroup.c                    |  54 ++++++++-
 tools/bpf/bpftool/main.h                      |   2 +
 tools/bpf/bpftool/struct_ops.c                | 109 +++++++++++++++++-
 .../selftests/bpf/prog_tests/bpf_tcp_ops.c    |  10 ++
 7 files changed, 192 insertions(+), 10 deletions(-)

-- 
2.43.0

