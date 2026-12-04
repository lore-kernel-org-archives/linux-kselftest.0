Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413499;
	b=W2pLgEemUx7cYWsKH8Ap5iG5sC8N5HgaCCovSo1JOAGQCP1MyHPhe1lX7vrVDjrUFXcS
	 kIRBjFkc1fXrjkn8Vk37vA3R+WZ+Ozq85oLoEQhIrVeivO4YQUJuTbNqO/w7Mrqthdk7P
	 2WKrU1aA7wiG7UfuH0HQBVPu3qV/V8XULvNUeGInLZR/T6Qa3i/ULyC7bhd5p1SxYj7Cn
	 tDota/QgrfqQfmPdThgWVtT9dFExPDEdsGDchLZObt21cKgEiioWJCTueVWQ0HDHn8DpI
	 /4mNVrrvTKXeSSDrOW6RKYVnseRvRJb56N5WIs1Z7al+79GttAoTWf+uffyzvyja7PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413499;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TuKZrt3D5KUfrYWxD1fuMagywyVwToVw+i9us/Ws1yM=;
	b=WAhpB447ShKEovoenLIeLnLV68c1kxSGt/c9wNk94jhsmsqeCZfCOQlsRX/oT2z+aE0C
	 bPllKaHJ6h6DeHB6vaKuaqo4lCtS1AL4NjGKQ0v8wXxAmMK+fhcv/GCAXTP7V12GICFNX
	 BowRfvfa9HjoHf3niR6ZJjN76CWJCqtyc8VpvH1pMA4TSHpXCTH2kIY+/tAQk9liQm2OZ
	 WtDVRYvLbtOcHrdUyhk7d1zGSpqfOCGnzxN9jPDgObOcmi/1w4uYkdP2oCl7k/SSLe8uS
	 xfrJ3UVkNOvChbcubpj0ZBgIL56e17RzDNif+cgAh75UYoQgYVxbzdGEwFLJ1a/dCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RhpmSz7S;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AC8606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AC8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RhpmSz7S
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ciSVpQDJHLgWFo4sfWfKRVz5q+ge1vl5xMsmWfEeFcQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796413496; v=1; x=1797018296;
 b=RhpmSz7SGTue7GCSc2eA4byiX+3jhF/7faRJ4Zmf3nOk9hadPKf14rega8gYCp4VuMvqVxMj
 P/kFEewH1Se3GxXTdlp20WmHA3TF6B6genWSXJZsx0q2/2kTVQOJMe3yeNwCLzlE72ZAcJIPng3
 IKWY+fao0gXNWsEWLKkILd2I=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ef519c0a07756d1;
	Fri, 04 Dec 2026 19:44:56 +0000
X-Mizu-Trace-ID: 5ef519c0a07756d1
X-Migadu-Flow: FLOW_OUT
Message-ID: <d504117f-c34e-4963-9e5f-6a191ab73dbd@linux.dev>
Date: Fri, 4 Dec 2026 20:44:51 +0100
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
Subject: Re: [PATCH] selftests: riscv: Handle a missing IMA_EXT_1 in
 which-cpus
To: Christian Sagstetter <christian.sagstetter@gmail.com>,
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, linux-kselftest@vger.kernel.org,
 linux-riscv@lists.infradead.org, Andrew Jones <andrew.jones@oss.qualcomm.com>
References: <20261204124130.1830295-1-christian.sagstetter@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261204124130.1830295-1-christian.sagstetter@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 13:41, Christian Sagstetter wrote:
> Kernels that support RISCV_HWPROBE_WHICH_CPUS can predate IMA_EXT_1.
> They return -1 in the key field when asked for the extension bitmap.
> The which-cpus selftest asserts that the key is recognized and aborts
> before running any of its seven checks.
> 
> Omit the last key from the three CPU filter queries when the probe
> reports it as unknown. Keep using IMA_EXT_1 when recognized, including
> when its bitmap is zero.
> 
> On a two-CPU riscv64 QEMU guest running Linux 6.12.117, the original
> test aborts and the updated test passes all seven checks. On Linux
> 7.0.13 both versions pass all seven checks with IMA_EXT_1 available.
> 
> Codex identified the compatibility issue, drafted the change and commit
> message, and ran the before-and-after tests.
> 
> Fixes: 462a94fb8ae8 ("riscv: hwprobe: add support for RISCV_HWPROBE_KEY_IMA_EXT_1")

Hi Christian,

While this indeed fixes the test, I'm not sure it fully qualifies as 
"Fixes" the commit functionality itself. ie only the kselftest is fixed, 
the existing hwprobe behavior is still correct.

> Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
> ---
>   .../selftests/riscv/hwprobe/which-cpus.c       | 18 ++++++++++++++----
>   1 file changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> index 587feb198..4a8222a33 100644
> --- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> +++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> @@ -84,6 +84,7 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
>   int main(int argc, char **argv)
>   {
>   	struct riscv_hwprobe pairs[3];
> +	size_t nr_filter_pairs = ARRAY_SIZE(pairs);
>   	cpu_set_t cpus_aff, cpus;
>   	__u64 ext0_all, ext1_all;
>   	long rc;
> @@ -114,7 +115,13 @@ int main(int argc, char **argv)
>   
>   	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, };
>   	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
> -	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
> +	assert(rc == 0);
> +	if (pairs[0].key == -1) {
> +		ksft_print_msg("IMA_EXT_1 unavailable, omitting it from CPU filters\n");
> +		nr_filter_pairs--;

nit: That remains tied to the lines below (ie pairs[2] contains the 
RISCV_HWPROBE_KEY_IMA_EXT_1 key). Maybe something more robust would be 
nice like zeroing/invalidting the key or whatever. If someone adds 
another key after that in future extensions, it will break again. But if 
that's the only way to do it, that's fine.

> +	} else {
> +		assert(pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
> +	}
>   	ext1_all = pairs[0].value;
>   
>   	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
> @@ -141,21 +148,24 @@ int main(int argc, char **argv)
>   	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
>   	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
>   	CPU_ZERO(&cpus);
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == sysconf(_SC_NPROCESSORS_ONLN), "set all cpus\n");
>   
>   	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
>   	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
>   	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
>   	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_EQUAL(&cpus, &cpus_aff), "set all affinity cpus\n");
>   
>   	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
>   	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ~ext0_all, };
>   	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ~ext1_all, };
>   	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == 0, "clear all cpus\n");
>   
>   	ksft_finished();
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks,

Clément



