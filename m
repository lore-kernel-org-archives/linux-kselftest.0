Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267251;
	b=fwM+2gvSD52QhnkLJd74GoQY7+aM3zkqZBIyHP+9B6GXIB93U0rQwqGIpRaphsN6xUoJ
	 Vg5mGXhpl+pB5ZyTXwFoavNwY7gS0zkfi9y/wDQitXNMK8ZIFrWmYXXFla1gIEAAjKW8Q
	 N/5buhm2Bv+04TPcX9WiUjcXAZ2W9lTomMIfjC19tDlDkV2BSw2Iw0TeC8BnEwymwORVg
	 BB8j03TWwforHyHeTK0UJI8k1k6lbqaCPeKKIqakZnMXDbhrJYEZUvamV1rXjo5xowCvq
	 H/ovptFkI2ZdD82DsPQmxvuEl/eSOWY39PZ5r7ha/h69THNTMxTBEQFvtxMSWniOZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
	b=pscRxxkdipPD0+9U5q7CPnjIIc9G1jCfytjkvIe/mbsdBFyfQCrj7s4GE0H8//GsTuGh
	 ODvg2+9g4/cje7XYA82jaD5+s6qUHMDSn1Y9KQd9H0wvKjQ4NvzT5tJ3UGTKNeWWL4bMj
	 o0R9+GKJxO2A1n+DWOAIbitszGC7BDajsLpbxABJDkQL1SxV5KypszhHh689SasgQg1co
	 w0vuF7uck+f2FfhWpu8q1F5uhRzwE0paEioTcrDvRYR7pAhEDUjpSXeC5UvduoNSDrt/D
	 HSTRo1Z7axmBVRKXdWaPuin4OMa6moyBbMWPOs7xSqWBdLgclqUMEZghpvs17eq+LZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2FD606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f71743cfafso23808465ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267250; x=1798872050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=KsiAGa3yF0v8hSVb9mr0PM2yKqZ3Ktoh1AY3nLE9x96pwH9XnEVernhGylzAyOUwjk
         BjxcmQMqbAOOP4PSg5MM2sIq23a2CnAPBLld5nhz7z+U1C10s/GNE32k5+zjgjgyeeCn
         6RIKKnRrASgCphwu6WWUX7Zqzxq/8AwrAe0N5N6tALSprip4/6IlwjarwzVgGYYHS65A
         Hv8CExrxl6ZHw+jVUn6IuAvI1jgvuRIQLft0kESDtiTqRwpYvT9CBzf4ONVIMJv1JP/7
         xbI0ySOnk4CKU08xtAX4gSLKHhIF1pfcZodiwjYP+nVanfU7Lz8UZCZ4aNg8D4Rl4aKD
         xrxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267250; x=1798872050;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=es3XxUdQvs8m6lcETVuOYAUxdyw98NvBLmboJQHxqV4NHDogBSDC0QQcPrKuJC+XaC
         FfUYKg0GiC08IAfpHt0yvlEnizq2bU9LITJ3XOTbCka8JthYJk4cYApuOUVv4gAbwxrC
         z1mqiU+VeI/1BK5pSoeYhQCIC2y9/JEHUfjIajbpMcNRRO6ZopRu4zXcxWHvQ1u7WACw
         ju9U+dFRJD0B+SK1M+Aqp7yDD54M8Swh0OT9ptPgG35LYyy3Q8pO73pNQ+xYI2iExEdn
         S85U5cE26JKQZTG059iT2FYU0UJZ6RH3ambXXCtQp2PSt26toxme3NFGka7AKhUWBXhr
         xoYA==
X-Forwarded-Encrypted: i=1; AL+hErE1cjjiLABpyLLpUJLLpA10keedyMLgEpzLupsnXuxXNJiXhOQIvUPlqS6A2eQeUS2juhBzM+0lf0fNImT8L5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvKYwPGnDTlJcAg/SU5IoLqISvivFrlKsM45EIgSnpiikBtdjS
	d1W+EjSdLSu5pLenWdqgtbMKTKdTHantuUPynAYIr7xwShXab2/E1fit
X-Gm-Gg: AZFdTZfs98k497HxA1l7nAoF7EBfVm8UQMUOU3phFpq0+ET86JKE3qxHv3V1Vhx7MlR
	yhqAFlmgYTv+90rrnxrjTXxsS8wlJorszDj76Hasgo3ColaaY5nnSbWnu1Pg8JW0XrtYza4QD8e
	gPLwannTSlhJAyDiUznVe1J66ccjUujr9CVp1eTVTvvF81klwXhUpjzV/5NwAF1ZQ+BMyNZcgOH
	ZjkfgIlFOQA3Vy6LyMwgxTlBiwBQlIIXBEZRHSUqonJqOmjTlTZvukBXC/0yiOLedxYM6+tqOXH
	wbF06r3EGCvV8gQIKU5i5xPDZZRjooLfUnDIMxG99Z9Ypvgpa5zvntVlvPw06JLKXI/aYPv8lOT
	8GE1lGg48fvdxlqQPORb68S77T1P6RMIxwY3yiOsYJx1d/BU4E2FYvfgqH1B6+SiyX+bXRiPCYT
	KuZhEY2Kyydb7fFTpSAfu5cgDWHdX2aTNIaqWXcTODc0bXvX89BGGPOIqtxvxjGGsHl7dMca62B
	L8WUCHi7gX6pO2wwccVNTZP4/f515/6KDzjnwl4fb5VD9ClLWL1MFHVjRvW8sqW7Xqfnjxi13EO
	MpjhyruaYoHl15x7rgOHY1Y4sdR3mStqQM/YWtg7Mret5YfdtqecyTcf6hI68UCJTpUVr/U6bv7
	3djA1VQ8xbNHR+KFzuXW9
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr110656335ad.47.1798267249499;
        Fri, 25 Dec 2026 22:40:49 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:40:48 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 0/2] Report the expected attach type in BPF program info
Date: Sat, 26 Dec 2026 14:38:45 +0800
Message-ID: <20261226063847.400359-1-jt26wzz@gmail.com>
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

On older kernels, attaching a multi-kprobe program to a perf event
could succeed. A call to bpf_get_attach_cookie() could then crash the
kernel because the helper expected a different run context. Both the
perf link path [1] and the PERF_EVENT_IOC_SET_BPF ioctl [2] now reject
this combination. Userspace still cannot determine the correct
attachment mode from the program FD alone.

This came up while adding multi-kprobe support to Aya. When Aya
reopens a pinned program, both regular kprobes and multi-kprobes
report BPF_PROG_TYPE_KPROBE. Asking the caller to supply the original
attach mode still leaves room for the same mistake.

The kernel uses expected_attach_type to distinguish programs of the
same type that require different attachment mechanisms. Userspace
needs the same information to decide how to attach a program when
all it has is a program FD.

This series exposes expected_attach_type in bpf_prog_info so libraries
like Aya can choose between a perf event and a multi-kprobe link
without asking the caller or trying an attachment first.

Patch 1 extends bpf_prog_info, updates the padding test and checks
the expected attach type in the existing fentry_to_cgroup_bpf test.
Patch 2 adds plain and JSON output to bpftool.

This focused test run passed under QEMU on x86-64.

  test_progs -t bpf_attr_size,bpf_obj_id,fexit_bpf2bpf/fentry_to_cgroup_bpf

I also checked bpftool output for five pinned programs on the patched
kernel and an older kernel. On the older kernel bpftool omitted the
field in both output formats.

I used Codex to trace how the kernel stores the attach type, draft the
changes and commit messages, and run the builds and QEMU tests.

[1] bpf: Force kprobe multi expected_attach_type for kprobe_multi link
    https://git.kernel.org/linus/db8eae6bc5c702d8e3ab2d0c6bb5976c131576eb
[2] bpf: Reject multi kprobe programs in perf event attach
    https://git.kernel.org/linus/6a6beb501ee74e8cfdd6f620f0a1d1f97cae245e

Zhenzhong Wu (2):
  bpf: Expose expected_attach_type in bpf_prog_info
  bpftool: Show the expected attach type in prog show

 include/uapi/linux/bpf.h                      |  1 +
 kernel/bpf/syscall.c                          |  3 +-
 tools/bpf/bpftool/prog.c                      | 43 +++++++++++++++++--
 tools/include/uapi/linux/bpf.h                |  1 +
 .../selftests/bpf/prog_tests/bpf_attr_size.c  |  2 +-
 .../selftests/bpf/prog_tests/fexit_bpf2bpf.c  |  2 +
 6 files changed, 46 insertions(+), 6 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

