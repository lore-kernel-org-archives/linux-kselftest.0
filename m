Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694632;
	b=yYnht9+5gvrqKUpP7U62FkpRKgAi3ObLssqpbBoB547iI5ydKy2sbDCeq5J2gttdrtZK
	 RKTXOqWYde2h+JX7Fw4rJEFrXSMtalWQp1T7Kz1IjB9kt+9Jbm4uSELoy+8QKW2wrwEqt
	 bYuNNbhhbpT0UidfZswA0+RS0hfyLjt84l/l9kcIrd6B1oFgEGcv2ULLpxmfCwFUlaEu4
	 7Qv1aFjaq7aMfZq/AcBE8aoCsXtPYM1WD8NFsNID1PW3lfQwamVfNjJWNK5RyPwOv/2+N
	 kp4OngT1KcE+/MVmHIDcqO8JIlh6CLg8ZSdfJxKli3l7aKrPMKt6NqyqzbxfslWLz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694632;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9MTPe2i9NEoVSb4/zK8Rp0wcxhCsu5sL9dKGcg52bMU=;
	b=LoKdaBq8oDrzftr50yshc1NlamoPTn8OaeXGXpCppV0cf19B6Du1CvJwpsQSUaMAF368
	 QpfWFwyHWvtwyXaGUL82evjVfNQjK3apY6VyVLcsNxj9ov51KKas55Al7SOaZyIwSulgH
	 p0Ggn1GZY/aTkSzER6QHQhF/00I/ntcBGMeOZB/Yz+llG502mOIwh4Krb1sJ1pD2KUdzl
	 90lxyp9+2Ojhy/z58+Q/epKb/VHaVjfOmN+z41ikRrYLNfj/NGKIDwnUiT2/7B22irx/N
	 lA3UpSwLWHjBcyAnN5xHv0ixlKZZmDqzfFxBJK+3dWfW7+jFmUTcd2WCZJzBroiSLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JNQ3dtn5;
	arc=none smtp.remote-ip=95.215.58.239
Received: from mta1.migadu.com (out-239.mta1.migadu.com [95.215.58.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16F4606A32F
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 15:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JNQ3dtn5
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lGqYik1/z8F/EyE/ViTsRraWRoqOzBcjk9dIYhcLCU8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797694628; v=1; x=1798299428;
 b=JNQ3dtn5E+4o6VTHlN9o97dfNk87SxYp68+UZdWxUCWv0wvoEjtnFC/+UPLAdINiVQ7/Y/cg
 I/6jJwnuE2u+iQjGpaGNVL4KgShS/h02fDTzHYSXDlx6QJ9O3fPMBnj6KSagoB1JbxpHhQ/G4sM
 8L4bGwXS+P/lN9+QMsbPolbo=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca69907cd857d9cf;
	Sat, 19 Dec 2026 15:37:08 +0000
X-Mizu-Trace-ID: ca69907cd857d9cf
X-Migadu-Flow: FLOW_OUT
Message-ID: <239f3c22-c284-4187-af23-c1f1c8676f99@linux.dev>
Date: Sat, 19 Dec 2026 23:37:01 +0800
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
Subject: Re: [PATCH] selftests: Add missing generated files to .gitignore
To: linux-kselftest@vger.kernel.org, shuah@kernel.org
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, surenb@google.com,
 hao.ge@linux.dev, abhishekbapat@google.com, brauner@kernel.org,
 aniketgattani@google.com, peterz@infradead.org, thehajime@gmail.com,
 Shuah Khan <skhan@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>
References: <20261108072735.36842-1-zenghui.yu@linux.dev>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261108072735.36842-1-zenghui.yu@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Shuah,

On 11/8/26 3:27 PM, Zenghui Yu wrote:
> Add .gitignore entries for test binaries that are generated during
> a build but leave git status dirty, and add the missing .gitignore
> files for the alloc_tag and nommu directories.
> 
> Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>
> ---
> 
> These are all trivial one-liner changes, so I have folded them into a
> single patch. Please let me know if you would prefer it to be split.

Gentle ping. Could you please take a look at it when you get a chance?

Thanks,
Zenghui

>  tools/testing/selftests/alloc_tag/.gitignore  | 2 ++
>  tools/testing/selftests/coredump/.gitignore   | 2 ++
>  tools/testing/selftests/exec/.gitignore       | 4 ++++
>  tools/testing/selftests/membarrier/.gitignore | 1 +
>  tools/testing/selftests/nommu/.gitignore      | 3 +++
>  5 files changed, 12 insertions(+)
>  create mode 100644 tools/testing/selftests/alloc_tag/.gitignore
>  create mode 100644 tools/testing/selftests/nommu/.gitignore
> 
> diff --git a/tools/testing/selftests/alloc_tag/.gitignore b/tools/testing/selftests/alloc_tag/.gitignore
> new file mode 100644
> index 000000000000..30fa3b6712c0
> --- /dev/null
> +++ b/tools/testing/selftests/alloc_tag/.gitignore
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +allocinfo_ioctl_test
> diff --git a/tools/testing/selftests/coredump/.gitignore b/tools/testing/selftests/coredump/.gitignore
> index e32f6e9006f6..6a9460c4450f 100644
> --- a/tools/testing/selftests/coredump/.gitignore
> +++ b/tools/testing/selftests/coredump/.gitignore
> @@ -4,3 +4,5 @@ coredump_socket_test
>  coredump_socket_protocol_test
>  coredump_signal_test
>  coredump_worker_test
> +coredump_notify_signal_helper
> +coredump_notify_signal_test
> diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
> index e42ecd4c908d..d39df26e5cf9 100644
> --- a/tools/testing/selftests/exec/.gitignore
> +++ b/tools/testing/selftests/exec/.gitignore
> @@ -28,5 +28,9 @@ binfmt_transparent_interp
>  binfmt_misc_loader
>  binfmt_loader_payload
>  binfmt_loader_payload_static
> +binfmt_bind_interp
> +binfmt_misc_delim
> +binfmt_misc_disabled
> +binfmt_misc_selfpin
>  *.bpf.o
>  vmlinux.h
> diff --git a/tools/testing/selftests/membarrier/.gitignore b/tools/testing/selftests/membarrier/.gitignore
> index f2fbba178601..031920478205 100644
> --- a/tools/testing/selftests/membarrier/.gitignore
> +++ b/tools/testing/selftests/membarrier/.gitignore
> @@ -1,3 +1,4 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  membarrier_test_multi_thread
>  membarrier_test_single_thread
> +membarrier_rseq_stress
> diff --git a/tools/testing/selftests/nommu/.gitignore b/tools/testing/selftests/nommu/.gitignore
> new file mode 100644
> index 000000000000..37da7c4765cd
> --- /dev/null
> +++ b/tools/testing/selftests/nommu/.gitignore
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +nommu_mmap_test
> +nommu_mremap_test
