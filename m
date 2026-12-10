Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861465;
	b=UGgN17aJqgF7czs1971VNXAjy2sRHx4gvnKNVfqKF+bWkP5n2neKEuvPTyBcn+FSKE8s
	 88wjvI4k8X/97sBGWzzZmDIPxK9II32aTzhH3JBODnU0uYnjTHLGjTMEKHFCb6KHbtQEe
	 h9NgdvBhkBSd/pgOfI3ps2mU6QBICBsA9GfCLO2Ju0GWfFfxHZCaCckpESFlCAeS9tKTu
	 V7K4O3dIHzBMq0S5q/REIr7bkGn6NdRufD+pPUzfapoLleuKtdKr6VmikGa+9nLA12Nlj
	 Bb98QfTVKVuf6fHnvxgOrdsKBBI6nUDxThaAFuuND0RBRRwX45mggvqExBs5jNlTG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c+LmboYUqMlneIlp2wJTxY9vPEwldmSIfrpzt2Gxpdw=;
	b=mzy1DsLmO4BC8V5OaasQYY/jVhPx9d1D9DZefB9YD5VTZh5pvSt90/EdvckReiWe4uXl
	 GTPo+aY6QwkypNCJXK+A+dwPtBw/OPq43cXtmRY++exfYzq1Md3qJK0uxNcf/Vxe9iO10
	 KAAV/ADTI2CZCN7x0m9iPTZpnm9uOw2n0ADl3h1DrdABqEWVYqAQY7MU3uyJeJFGPtfi5
	 oF9Hxod7d5wOyHOQN1jAJCsRfJVTf8TpPJTrBUL3SZGbUt4x+FTg9I/xEiTF98QKreDTZ
	 77dLgKmeovft55Mr73jp7TFQZellb+bwt8GoFKBjCxzUHaHSwdxXMRuGOKjA995Ir2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhmL2b+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629FD606A33F;
	Thu, 10 Dec 2026 00:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhmL2b+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D6C1F00936;
	Thu, 10 Dec 2026 00:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861465;
	bh=c+LmboYUqMlneIlp2wJTxY9vPEwldmSIfrpzt2Gxpdw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NhmL2b+WqGy4BnNzUkUhNh0NRIMeTL0FlFj7HML1FGi/jYS6evZ8O64WoB2qJaet5
	 PehbsEmmsDCwF59gIOBRI8LllDbB2U2DYSRQY9o1Varj/vKnou2Y5KR3aAX4VPBxe8
	 RlCJf+rbnBnPZRutqGW+xC+Kcg8X6OKcpWERZ2STZnokS6iem7wJ3lTixv2H0C/dqh
	 aMjiUW0tizZCjL0uDrfxm8Nb4CxbQLPa6Whnp4o4Kc/FEFUNr/n28n+2BEGbZIwLUA
	 x5um7w91RDDYFtfMH9smzFZ5Tx23xQLnMY8V/kyIhxmILAar7b+r8dwSStiulmL+Q3
	 eEBVybNsgTtgQ==
Subject:
 Re: [PATCH net-next v7 13/14] selftests: dpll: add concurrency stress tests
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:11:03 +0000
Message-ID: <179686146381.3148.4397975251465755465@kernel.org>
In-Reply-To: <20261207120849.1074905-14-poros@redhat.com>
References: <20261207120849.1074905-14-poros@redhat.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/drivers/dpll/dpll_stress.sh,
  delete_worker_devices() removes every configfs directory named…
- [Low] cleanup() in tools/testing/selftests/drivers/dpll/dpll_stress.sh
  checks a pid with pid_running() and then signals it with a separate…

--

selftests: dpll: add concurrency stress tests

This adds stress tests that create and delete dpllsim devices from several
worker subshells at the same time. It also adds a test that keeps several
devices with many pins live and checks that each one shows up on netlink
with all its pins. The parent reserves a clock-id range for each worker and
removes anything a worker left behind by name, both at the end of the test
and from the cleanup handler.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_stress.sh b/tools/testing/selftests/drivers/dpll/dpll_stress.sh
> index 46e6c3dc8f28b..cbbaf5dafea38 100755
> --- a/tools/testing/selftests/drivers/dpll/dpll_stress.sh
> +++ b/tools/testing/selftests/drivers/dpll/dpll_stress.sh

[ ... ]

> @@ -38,18 +51,130 @@ untrack_device()

[ ... ]

>  cleanup()
>  {
>  	# A second signal must not abort the teardown half way.
>  	trap '' INT TERM
>  
> -	local dev
> +	local pid dev base
> +	local pids=() shell_jobs=()
> +
> +	# A worker forked right before the signal arrived may not be
> +	# recorded yet, so the jobs of the shell are taken as well.
> +	mapfile -t shell_jobs < <(jobs -p)
> +	mapfile -t pids < <(printf '%s\n' "${BACKGROUND_PIDS[@]}" \
> +				   "${shell_jobs[@]}" | grep . | sort -u)
> +	# Only a process that is still a running child of this shell is
> +	# signalled, see pid_running, a recorded pid may have been reused
> +	# since its worker finished.
> +	for pid in "${pids[@]}"; do
> +		pid_running "$pid" && kill "$pid" 2>/dev/null
> +	done

[ ... ]

> +	pids_gone "${pids[@]}"
> +	for pid in "${pids[@]}"; do
> +		pid_running "$pid" && kill -KILL "$pid" 2>/dev/null
> +	done

[Severity: Low]
The comment above pid_running() says the check narrows the window but
cannot close it. Can the check and the plain-pid kill still race here?

Suppose a worker finishes its exit trap after pid_running() has returned 0.
bash then reaps it from its SIGCHLD handler. If the kernel hands the pid to
a new process before kill runs, the SIGTERM or SIGKILL, sent as root, goes
to an unrelated process.

The chance of this is very low, since reusing a pid that quickly requires
the pid space to wrap.

The workers are jobs of this shell, and cleanup() already uses jobs -p.
Would signalling them by jobspec (kill %N) close the window instead of
narrowing it?

In that path, bash's kill_pid() blocks SIGCHLD around the job lookup and
the kill. While it is blocked, a worker that has exited stays an unreaped
zombie, so its pid cannot be reused. A job that is already gone fails with
"no such job".

[ ... ]

> +test_concurrent_workers()
> +{

[ ... ]

> +	for _ in $(seq 1 "$STRESS_CONCURRENT_PROCS"); do
> +		# Devices an earlier run left behind may hold clock-ids, the
> +		# range moves past them as dpllsim_alloc_clock_id does for a
> +		# single one. There are only so many, a free range comes.
> +		while :; do
> +			dpllsim_alloc_clock_id_range \
> +				$((STRESS_WORKER_ITERATIONS + 1))
> +			base=$DPLLSIM_CLOCK_ID
> +			worker_names_free "$base" && break
> +		done
> +		WORKER_BASES+=("$base")
> +		concurrent_worker "$base" &
> +		BACKGROUND_PIDS+=($!)
> +	done
> +
> +	for pid in "${BACKGROUND_PIDS[@]}"; do
> +		wait "$pid" || failed=1
> +	done
> +	BACKGROUND_PIDS=()
> +
> +	check_err "$failed" "some concurrent workers failed"
> +
> +	# A worker whose devices could not all be removed stays recorded,
> +	# so that the cleanup handler tries again.
> +	for base in "${WORKER_BASES[@]}"; do
> +		if ! delete_worker_devices "$base"; then
> +			check_err 1 "cannot delete the devices of worker $base"
> +			remaining+=("$base")
> +		fi
> +	done
> +	WORKER_BASES=("${remaining[@]}")

[Severity: Medium]
Could this sweep remove a dpllsim device that belongs to someone else?

delete_worker_devices() deletes every $STRESS_DEV_PREFIX<base + i>, for i
in 1..STRESS_WORKER_ITERATIONS, by name alone. The only ownership check is
worker_names_free(), and the parent runs it once, before the fork.

The sweep runs for every recorded base, even when all workers exited with
status 0. In that case each worker has already created and removed every
device in its range, so the sweep can only find a directory someone else
created.

Suppose another root process creates st<base + i> after worker_names_free()
has checked it. If the worker has not reached i yet, dpllsim_create_device()
refuses the name:

tools/testing/selftests/drivers/dpll/dpll_lib.sh:dpllsim_create_device() {
    ...
	# A directory of that name was left behind by something else and
	# must never be recorded as a device of this run.
	[ -e "$dev_path" ] && return 1
    ...
}

If the worker is already past i, nothing checks the name at all. In both
cases delete_worker_devices() then calls dpllsim_delete_device() on that
name. That undeploys the device, removes its pins and removes the
directory.

A base whose sweep fails stays in WORKER_BASES. cleanup() then sweeps it by
name again at script exit, possibly much later.

This seems to go against the ownership rule the library sets up in this
series. dpllsim_create_device() records a name only after its own mkdir
succeeds. dpllsim_delete_device() clears DPLLSIM_CREATED_NAME so that a
later cleanup does not remove a directory someone else has since created
under that name.

The commit message also says such a device is not to be "removed with the
devices of the worker".

Would it work to sweep only the workers that failed or were killed? Another
option is to have each worker report back the names it created and could
not remove.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
