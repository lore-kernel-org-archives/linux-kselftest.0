Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420120;
	b=1hwe0IA+kWT4UbnNuR9iu10BVyWv/A884d4vDAIcueiOYG/G809IoIY/+tMp9diB+lZa
	 aOgA+TNxAGsSTuB/btfWjVHz4eRKHAPNRfhcLCrkcv9AQNItMDJdfA4X1aCQh4jOamASt
	 jM8Pehxi1FToZl96tFsbkKDAXiyDUH+ypiHW1+rbt6mBmy6tU0uitVEVRdk01FS59zYup
	 G2rfumsLSyFvIXq3lvmNrSTN3B6rAEkF/lJO6emMs5j9aNit5/nUXXw1lPxIbYxvyWK8L
	 iq14ciOqwZcLscY3kfVmr99N0wb24c5nCwJWVpafe6bllGX6qiboaBqcoUHC6nPuEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420120;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=O8czYmBSk0M7z17QVUXBU3mm9U/UFTaxbzmL4eB113I=;
	b=iGQ61PuALmxLzQyj81YNFy2NBFYbwPcAdA7OPOXSJukClmzpDzRAkVlq+xKDjGgzdkCE
	 nmEltbTUvd3YY+PL/7vi3uS/nMV9FUYthZO5tyoW5zjW2r0FIuZJNqnYZ0cIFlGdPwYiH
	 AXjN6V4vWkPm87YVdo7sjBw0f96SUt8kb1g9NYbNOa7o86yNg3GpT3U0PqZn7BAL2ca2v
	 luCecI+oF8BHD0XL3VPtexytu4KgYfrx+YOJgv5bxqQ8+e86JvWFwCsrFDWag/1loTrDC
	 h4KmySM2TVuTGEGEeqTTbhoeFdnQsbSbjWyvTkk2uirwqpOdmwsP5gVue81qQRY59CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r9Q2AZts;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (unknown [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F256D606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 21:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F256D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r9Q2AZts
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TXB05jO9Or04ktGloiVD14JQkur/bDzPoIMmx/QNU7Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796420116; v=1; x=1797024916;
 b=r9Q2AZtsxHmuzlfrYEYNmZGO07kX9t97xo3nIwPP+YEtYymlZRYuoLlkdQCpGdiIiJV66wjL
 Y+DFnZyt8TkveL/6eXoWLOSlYfx+AHQPFAwlCd/ToH4+jlRFQUQnRMLrsL0W9IlUFK2niov5fLE
 FO7BgcXR3FSRxQbPWdk8wybU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 474db04c0d8022b1;
	Fri, 04 Dec 2026 21:35:15 +0000
X-Mizu-Trace-ID: 474db04c0d8022b1
X-Migadu-Flow: FLOW_OUT
Message-ID: <1d6968a9-5901-46ae-9d87-79f1f5256c20@linux.dev>
Date: Fri, 4 Dec 2026 22:35:11 +0100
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
Subject: Re: [PATCH v2] selftests: riscv: Handle a missing IMA_EXT_1 in
 which-cpus
To: Christian Sagstetter <christian.sagstetter@gmail.com>,
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, linux-kselftest@vger.kernel.org,
 linux-riscv@lists.infradead.org, Andrew Jones <andrew.jones@oss.qualcomm.com>
References: <20261204202918.1884856-1-christian.sagstetter@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261204202918.1884856-1-christian.sagstetter@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 21:29, Christian Sagstetter wrote:
> The which-cpus selftest started requiring IMA_EXT_1 when support for
> that key was added. Older kernels that support WHICH_CPUS return -1
> in the key field as specified. The assertion in the selftest then
> aborts before it can run any of the seven checks.
> 
> Build the CPU filters from the extension keys that hwprobe recognizes.
> Keep requiring BASE_BEHAVIOR and IMA_EXT_0. Omit an unknown optional
> key wherever it appears in the list, and keep a recognized key even
> when its bitmap is zero. Reuse those filters for the two positive
> queries and complement the extension bitmaps for the negative query.
> 
> On two-CPU riscv64 QEMU guests, all seven checks pass on Linux 6.12.117
> without IMA_EXT_1 and Linux 7.0.13 with it. Codex helped identify the
> selftest regression, draft the change and commit message, and test it.
> 
> Fixes: 462a94fb8ae8 ("riscv: hwprobe: add support for RISCV_HWPROBE_KEY_IMA_EXT_1")
> Reviewed-by: Clément Léger <clement.leger@linux.dev>
> Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
> ---
> Changes since v1:
> - Append recognized extension keys as they are probed, instead of
>    shortening a fixed list. An unknown key can appear before a known one.
> - Clarify that Fixes identifies the commit that introduced the selftest
>    assertion. Both kernels returned the documented hwprobe results.
> - Tested the ordering case by inserting an unknown key before IMA_EXT_0.
>    Traced all three filter queries on 6.12.117 and 7.0.13. The supported
>    keys after the missing key remained in each query.
> 
> v1: https://lore.kernel.org/r/20261204124130.1830295-1-christian.sagstetter@gmail.com/
> Review: https://lore.kernel.org/r/d504117f-c34e-4963-9e5f-6a191ab73dbd@linux.dev/
> 
>   .../selftests/riscv/hwprobe/which-cpus.c      | 57 ++++++++++---------
>   1 file changed, 31 insertions(+), 26 deletions(-)
> 
> diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> index 587feb198..66d6e2512 100644
> --- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> +++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
> @@ -83,9 +83,16 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
>   
>   int main(int argc, char **argv)
>   {
> -	struct riscv_hwprobe pairs[3];
> +	static const __s64 ext_keys[] = {
> +		RISCV_HWPROBE_KEY_IMA_EXT_0,
> +		RISCV_HWPROBE_KEY_IMA_EXT_1,
> +	};
> +	struct riscv_hwprobe filters[1 + ARRAY_SIZE(ext_keys)] = {
> +		{ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR },
> +	};
> +	size_t nr_filters = 1;
> +	struct riscv_hwprobe pairs[2];
>   	cpu_set_t cpus_aff, cpus;
> -	__u64 ext0_all, ext1_all;
>   	long rc;
>   
>   	rc = sched_getaffinity(0, sizeof(cpu_set_t), &cpus_aff);
> @@ -102,20 +109,22 @@ int main(int argc, char **argv)
>   	ksft_print_header();
>   	ksft_set_plan(7);
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, };
> -	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
> -	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_BASE_BEHAVIOR &&
> -	       pairs[0].value == RISCV_HWPROBE_BASE_BEHAVIOR_IMA);
> +	rc = riscv_hwprobe(filters, 1, 0, NULL, 0);
> +	assert(rc == 0 && filters[0].key == RISCV_HWPROBE_KEY_BASE_BEHAVIOR &&
> +	       filters[0].value == RISCV_HWPROBE_BASE_BEHAVIOR_IMA);
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, };
> -	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
> -	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_0);
> -	ext0_all = pairs[0].value;
> +	for (size_t i = 0; i < ARRAY_SIZE(ext_keys); i++) {
> +		struct riscv_hwprobe pair = { .key = ext_keys[i] };
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, };
> -	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
> -	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
> -	ext1_all = pairs[0].value;
> +		rc = riscv_hwprobe(&pair, 1, 0, NULL, 0);
> +		assert(rc == 0);
> +		if (pair.key == -1 && ext_keys[i] != RISCV_HWPROBE_KEY_IMA_EXT_0) {
> +			ksft_print_msg("Omitting unsupported extension key %lld\n", ext_keys[i]);
> +			continue;
> +		}
> +		assert(pair.key == ext_keys[i]);
> +		filters[nr_filters++] = pair;
> +	}

Looks more robust, thanks !

Clément

>   
>   	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
>   	CPU_ZERO(&cpus);
> @@ -137,25 +146,21 @@ int main(int argc, char **argv)
>   	rc = riscv_hwprobe(pairs, 2, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0, "duplicate keys\n");
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
> -	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
> -	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
>   	CPU_ZERO(&cpus);
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == sysconf(_SC_NPROCESSORS_ONLN), "set all cpus\n");
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
> -	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
> -	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
>   	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_EQUAL(&cpus, &cpus_aff), "set all affinity cpus\n");
>   
> -	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
> -	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ~ext0_all, };
> -	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ~ext1_all, };
> +	for (size_t i = 1; i < nr_filters; i++)
> +		filters[i].value = ~filters[i].value;
>   	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
> -	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
> +	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
> +			   RISCV_HWPROBE_WHICH_CPUS);
>   	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == 0, "clear all cpus\n");
>   
>   	ksft_finished();
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

