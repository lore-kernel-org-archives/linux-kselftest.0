Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861460;
	b=S9irk3zrSRsBCpQDAWzqXBrxt9iGc/08H8ZzileqBI+txCerYdD51WwPWQN/G7OtcPnL
	 qJ3zausxx7be5VjwKstMBXEF6jTS6LZdQecASXuYXDnLrdU8vCLRkRkYv8raPPxUZ9Ii/
	 Si0XPP6/vCtUWOezYBCm5g07xPGH6Stl1t5lgnXtYYBe4Gc7JogNQFamBpenZ1TqQeiuW
	 PAqfl4wK9dZs+RrIGDMX0+U1yu1QVKBeSqxxSkUYKnKXowQpK9NcOr6ZwxYCr+UFBwJxY
	 qev7w0ipoZG+EzLVVNDgBiGqT/32jUeDtjCpocNBnuuM97VnZv0RzcIPCUKYp4ZM/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861460;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4dk4Atw6keA0yDBK+W3+pUljhlriegFJqAINST5cBVc=;
	b=SGUSxBNS+N72Tjpo5aTQ8+HJxAOVZkQAGFwv7MuU+yedL6f7LOt/8a9zs7DMAMd2mEuE
	 5SkYKgm468TcBMfqmndo6bSNvanUq5N+NZqOM+/U02V4ZDlO+p0q4Mo/RzEZcD5GYbtci
	 HGaAHQVnxv5tujrIqRcUKO9rVpR63nq8wg74G1X4Sfl40oN+N5f0gC3WAmh2MByHW0fAZ
	 3dgOiZvfgo2Qd7OzvIQiknrxbZj5PwCXUUVfKwYJT8jtZql/Q+aEaZqj91QNUU1tS00L7
	 D7pRByY+2EgNXVK/HQf4QiwUGHcjkGhfBiViC6Mdh788C00tDObJlOgKYY9nII8SV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcSF+K1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2AC606A323;
	Thu, 10 Dec 2026 00:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcSF+K1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1141F00936;
	Thu, 10 Dec 2026 00:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861460;
	bh=4dk4Atw6keA0yDBK+W3+pUljhlriegFJqAINST5cBVc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EcSF+K1LjN3/VvQ4zZCewoSWs/EU7yNOPHATKxDeUxoMKnQLmzSw7DdmKr5V3y1DN
	 8WxdPB2q1ZxYJrZ1R0LWDR0+FspibQt7tRhJJDFOPljTKKZArJI9lPAaV0FM7aP+s+
	 BeZoeYWTlXhBoCcII+GUE0hFTxSZ6ubuVBph/tznK68dBu/rIaSOl1QRZYT57oao1W
	 oftxViijjdNMcBbuXm5ifeiBig00Yb16VjHGnsq5+ZwKEB5MyWpg0a36FpwNxG1erf
	 ZBpZNN6N23bZWpCWUj5xNAelu4fa8ovtv9qgAgr1j3qEBq58Vch6Rz7tOlCG1TbK42
	 21yOxVsDrqS8w==
Subject: Re: [PATCH net-next v7 06/14] selftests: dpll: add pin state tests
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:10:58 +0000
Message-ID: <179686145873.3148.6023661554619537306@kernel.org>
In-Reply-To: <20261207120849.1074905-7-poros@redhat.com>
References: <20261207120849.1074905-7-poros@redhat.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In tools/testing/selftests/drivers/dpll/dpll_lib.sh, the comment
  above dpll_restore() says "The status of the setter is returned as…
- [Low] pin_is_spare() and pin_ranks_below_refs() in dpll_features.sh end
  their jq calls with `jq -e ... &> /dev/null || return 1`.

--

selftests: dpll: add pin state tests

This adds dpll_features.sh. It picks a spare input pin, moves it between
disconnected and selectable over netlink, checks the readback and then
restores the original state. The stress script gains a pin state flooding
test, and dpll_lib.sh gains a state setter, mode and operstate getters, a
capability check and a helper for deferred restores.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_features.sh b/tools/testing/selftests/drivers/dpll/dpll_features.sh
> new file mode 100755
> index 0000000000000..29d520ad41225
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/dpll/dpll_features.sh

[ ... ]

> +# Return 0 when the pin ranks below the reference on every device it is
> +# registered on, a lower value ranks higher, so that offering it to the
> +# automatic selection cannot make any of them switch to it. A device
> +# that shows no reference counts against the pin, an unlocked one would
> +# lock to it. Return 1 otherwise and 2 when the pins could not be dumped.
> +# $1: pin id
> +pin_ranks_below_refs()
> +{
> +	local out
> +
> +	out=$(dpll pin show -j 2>/dev/null) || return 2
> +	jq -e --argjson id "$1" '

[ ... ]

> +			all($refs[]; type == "number" and . < $mine.prio))' \
> +		<<< "$out" &> /dev/null || return 1
> +}

[Severity: Low]
Should this tell a jq error apart from a false result?

With jq -e, status 1 means the expression evaluated to false or null. jq
also exits 2 when it cannot parse its input and 5 on a runtime error. The
"|| return 1" turns all of these into "does not rank below the
reference". pin_is_spare() further down ends its jq call the same way.

If the dpll tool exits 0 but prints output that jq rejects, the callers
read the result as a property of the hardware, not as a failed query:

test_pin_state_transitions():
		pin_ranks_below_refs "$PIN_TUNE_ID"
		case $? in
		...
		1)
			log_test_skip "DPLL pin state transitions" \
			    "the spare input pin could be selected"

pick_tune_pin():
		pin_is_spare "$DPLL_DEV_ID" "$pin_id"
		case $? in
		...
		1)
			continue

In that case pick_tune_pin() leaves PIN_TUNE_ID empty and the test logs
"no spare input pin". pin_tune_spare() logs "the input pin is not spare
any more". On a device given through DPLL_DEV_ID or DPLL_DRIVER, both of
these are skips.

The commit message says "A pin that cannot be queried is a failure, not a
pin that is in use or lacks a capability". dpll_pin_has_capability() in
this same patch already maps any jq status other than 0 or 1 to 2:

	case $? in
	0)
		return 0
		;;
	1)
		return 1
		;;
	*)
		return 2
		;;
	esac

Could pin_is_spare() and pin_ranks_below_refs() handle the jq status the
same way?

[ ... ]

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_lib.sh b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> index b6633e3a4af1c..8473499281baf 100644
> --- a/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> +++ b/tools/testing/selftests/drivers/dpll/dpll_lib.sh

[ ... ]

> +# Run a setter that puts a pin back and log when it fails. The scripts
> +# defer their restores through this, defer reports nothing about what
> +# it runs and a pin left changed would go unnoticed. A failed restore
> +# fails the run, since the test that deferred it has logged its result
> +# already and defer drops the status. The status of the setter is
> +# returned as well, DEFER_PAUSE_ON_FAIL stops on a failed restore.
> +# $1...: setter and its arguments
> +dpll_restore()
> +{
> +	local reason
> +
> +	"$@" && return 0
> +	reason=${DPLL_LAST_ERR%%$'\n'*}
> +	log_info "restore failed: $*${reason:+, $reason}"
> +	EXIT_STATUS=$(ksft_exit_status_merge "$EXIT_STATUS" "$ksft_fail")
> +	return 1
> +}

[Severity: Low]
This isn't a bug, but the comment says "The status of the setter is
returned as well", and the commit message says dpll_restore "returns its
status". On failure the function returns a fixed 1 instead.

dpll_pin_set_state() returns the exit status of the dpll tool. If the
tool exits with anything other than 1, __defer__run() in
net/lib/sh/defer.sh prints the wrong value under DEFER_PAUSE_ON_FAIL=yes:

	echo "... ended with an exit status of $ret"

The pause still happens, because __defer__run() only checks for a
non-zero status.

Would saving the status right after the setter fails match the comment?
For example:

	"$@" && return 0
	ret=$?
	...
	return $ret

Or the comment could be changed to say the function returns 1.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
