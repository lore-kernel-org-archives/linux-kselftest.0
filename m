Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343089;
	b=g3jlfYUmwPdrRgLeyWrmLNE/jHyZdiYcT9yn08D/znL/ckUlCgR6KiRK5evQATseFNWe
	 JRHlgNrduao5XffEVtdAUeMcCisD9TJButsmGJTxGrFdagpYJQiOzzoEu00YFzWR88UfZ
	 pZnsC76IW1pF3bzcolgGZX+ZlS9Ks5DfQEaCGOYd9uPyJXcgC4iQnV7rl6QkP7Isp5UOY
	 0v31TI62V41wOEmv1x/4pIdOr3akAsKjoY1uB1c8NUzGD99PYlxIzJl8b/QPksMsAKRJN
	 QQBJk62wkyoNWjmK8luevFQFR2Yp+d5WolRvT7lsZKHBaDia6TQ/Q3I/E0XMYoTE8jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343089;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=1f2u+NZueP6wy4TjxJ/U94M+7G5BPCiUKOqPr4LzrWI=;
	b=DhM9+qF9pTVQNe9X+kW4eM3sGSIh0CHO5Lf6d/OypUwR4oYdS0sFfIeTFdvdSCxkOcS5
	 C6ZZ2rdDTXhLvJGFeGJJ3yplDUX+vb+M2Aw95AKJsRB2eS0GvStxmFh15gEFigTM8Gz6M
	 9SrbJHP/lQSaIqiSuK9TwDGqYrE0AcmCxZ+SFRdJZ6yqtNA3qw4r8HPN8y3iSX3k7lqyp
	 ahJws7Ec3rY6GEnvOUrqSW0KzO7ghzvG2Q7/YEb+8vupsntHdH0CEemqX8fj7VDrLIDNO
	 UU7QrTeqgiaw5+ECkf6YShWEb2BYY6Kw9Jme7gnqYO5XamCq1U/ZLXlDUbFsKTQp7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jN6Rn5OK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACDF606A31D;
	Tue, 15 Dec 2026 13:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jN6Rn5OK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 398874E419C9;
	Tue, 15 Dec 2026 13:58:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0995860080;
	Tue, 15 Dec 2026 13:58:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 081C2103C105F;
	Tue, 15 Dec 2026 14:57:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343084; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=1f2u+NZueP6wy4TjxJ/U94M+7G5BPCiUKOqPr4LzrWI=;
	b=jN6Rn5OKdgfGKvdqpwIWpyVsc0KTLBqY4Hq14LRU1UZ1je4FbgidMlsuD+jxUsDPj3NKPE
	NwWSilfzHR1Qjmjzmt+kQ9XepfipaeGM0PG771fuolpDiNUV+hl0APIoTRQTAHgx44JYXV
	u5u2g9gxuyaoUqApjh7tBs3zFo9YpzErbgRIgZT97AHzopxTTcIBxID6mWkZw1MjaW1qyi
	CRtIOXdeFXk96aTkXRLvfk/zpcQzeGbqM+mONd79XzvN21sq2E551wcVpd937OXApHZrg/
	nKXOVTosEpkZo1ulAOjjvoyzpVQKaLiVJJvB4LHdpZkXvKDP+bpm+MTpAa3ItA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Subject: [PATCH bpf-next 0/6] samples/bpf: drop perf event samples
Date: Tue, 15 Dec 2026 14:57:52 +0100
Message-Id: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQqDMBAFryL73UCSosVepRRJ4tNusWnI2iKId
 2+qn8N7MysJMkPoWq2U8WXhdyxgThWFh4sjFPeFyWrbGGNrFSa42Pk0dOJeaYIo3V5s6+uz16a
 n4qWMgZe9eaNyVBHLTPdjkY9/Isz/JG3bDw9BFJF/AAAA
X-Change-ID: 20261125-clean_bpf_samples-09729b53b01d
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,
following the large conversion effort in the tools/testing/selftests/bpf
directory (porting any isolated test located in there to the test_progs
framework), this new series is the starting point of a large cleanup of
the samples/bpf directory, with the larger goal to eventually completely
get rid of it.  There are indeed many overlaps between this directory
and the selftests directory. Any new feature or important modification
in the BPF subsystem nowadays is expected to receive a corresponding
test in the latter directory. This first series focuses on perf-related
samples, porting the missing parts to selftests before dropping the
corresponding samples.

---
Alexis Lothoré (eBPF Foundation) (6):
      samples/bpf: Drop stale test_overhead build rule
      selftests/bpf: Rename pe_preserve_elems test to perf_event_helpers
      selftests/bpf: Add tests for other bpf_perf_ helpers
      samples/bpf: drop the trace_event sample
      samples/bpf: drop the tracex6 sample
      samples/bpf: drop sampleip example

 samples/bpf/.gitignore                             |   4 -
 samples/bpf/Makefile                               |  10 -
 samples/bpf/sampleip_kern.c                        |  38 ---
 samples/bpf/sampleip_user.c                        | 234 --------------
 samples/bpf/trace_event_kern.c                     |  79 -----
 samples/bpf/trace_event_user.c                     | 352 ---------------------
 samples/bpf/tracex6.bpf.c                          |  81 -----
 samples/bpf/tracex6_user.c                         | 222 -------------
 .../selftests/bpf/prog_tests/pe_preserve_elems.c   |  66 ----
 .../selftests/bpf/prog_tests/perf_event_helpers.c  | 126 ++++++++
 ..._preserve_elems.c => test_perf_event_helpers.c} |  33 ++
 11 files changed, 159 insertions(+), 1086 deletions(-)
---
base-commit: 6f50475fbd77ad32e7c148f43ddf475284a529a1
change-id: 20261125-clean_bpf_samples-09729b53b01d

Best regards,
--  
Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>

