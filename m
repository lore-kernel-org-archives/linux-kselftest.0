Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329986;
	b=J09lgr0W6Bs8v/MkHNj+y2VK16PvcTTvmag4abCzZX8HWaQHqsP3ngiOQ0avfuy6i2NB
	 t8YhxgLTYLyVi6hOTSfiBgezfoQVMSG7EDzvVQKxv/Ih9HmxsDiPDJ4rSrhm6oAvvL8aH
	 lZrzgcYwMH3UYifj8kj1JB0KhxElJV2srKonuIhq9wzUpVARs5YvpQ1/9V+c3/A+raxse
	 cCiDKuCVbA/5PPpY29kHxCWo6xOrt7H/oUoWkm6BqSPWbb7GWSt03MlC3wlEx4n64XEZS
	 zeXAOYQ7seKDhrnymEa6BeOOreecVnUqSJDEyiunE/sa5QFMIPY88YzlnQ3qc6D/n7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329986;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x5cVGkoFUWIxIVlas/S1afNEajXgbKbYzM9rWkfusks=;
	b=2K6F0t+QVMjoorRz6qGGdax+mBkaBnItI1bpnDjRo9R3hMOWC8TryHXm3OhHqdXHroCh
	 jbpGwnaRx2mzY/G+CAbAVdykc5/1fyDnKAir/+KA/tu+N2+edgk3MwVJ32n8tpWJeYTZk
	 bqoRgviLHVYMXvrLoAiiqmAoZjpEW8IPjTO2I/tZaTyVvxe8cH9HXI9pwoCgzB9IxRj4Y
	 seLFzFXeDBgM5V5hqJubERLm68GYMIAX6qE6JzsYskIwnFSf+yWLNPIeT/7qtd9z/5QYl
	 4jE5n1cPWZqwaK8m9wHwMnyuQU4nb/VKH6Xg8vJ9l5zCocHLFYjtEthO5KlMK+OAWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ldqGN/ie";
	arc=none smtp.remote-ip=91.218.175.231
Received: from mta0.migadu.com (out-231.mta0.migadu.com [91.218.175.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B81606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldqGN/ie
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hp3aB71squ+F0RIBG2D+KhB2TO09z0xc64BzD0BFeL4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797329984; v=1; x=1797934784;
 b=ldqGN/iek9WZ4lTNKajNp5xgnrge09Bp9NRnEA04qGXoxTAJx8NZ/3VkVEWIsOApIx0e3dY4
 fFA7ApiEhUzQJuWjwOdCrNC5bqyDjUB+zv2SibCJwJNI9nQFQTQ962N3N3BQa1ZuCXTA9u+aCEF
 OI99nmXREx6yT+hZ0JA6WrAI=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d1e388c6f8702f4;
	Tue, 15 Dec 2026 10:19:43 +0000
X-Mizu-Trace-ID: 6d1e388c6f8702f4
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
Subject: [PATCH bpf-next 0/4] bpftool: Make per-cgroup struct_ops visible
Date: Tue, 15 Dec 2026 18:18:06 +0800
Message-ID: <20261215101923.12874-1-jiayuan.chen@linux.dev>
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

Jiayuan Chen (4):
  bpftool: Show the cgroups a struct_ops is attached to
  bpf: Allow querying all struct_ops attached to a cgroup
  selftests/bpf: Test cgroup struct_ops query without type_id
  bpftool: Show struct_ops attached to a cgroup

 kernel/bpf/cgroup.c                           | 20 ++++-
 .../bpftool/Documentation/bpftool-cgroup.rst  |  4 +
 .../Documentation/bpftool-struct_ops.rst      |  3 +-
 tools/bpf/bpftool/cgroup.c                    | 88 +++++++++++++++++++
 tools/bpf/bpftool/struct_ops.c                | 82 +++++++++++++++++
 .../selftests/bpf/prog_tests/bpf_tcp_ops.c    | 10 +++
 6 files changed, 202 insertions(+), 5 deletions(-)

-- 
2.43.0

