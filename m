Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948734;
	b=UvPlNTlX/B/s7O0PvlMyfWAYcKnDKXku7PY8dBUT/GegZmTKjQTyg9xJyPqUx+cWAWCS
	 0iof4x9B9y5HRggd9xkNd0pdqNn9A17MwYikG+45b+W2dNLiY+X20aOyWUnxPo6AXrUuD
	 f12/jKZ257t25+s87Fb16R6BGhSuslrW8FGFBfNGQi0hdbQIOmActIgKmT3aL6uakTH/Q
	 E8z1+oLCw5e1cMoKpdt3ZdTOgUxLgoLtEBM0LQUf/npxLaWIRaqp7tIZi+3Ek1AHLQ3BM
	 yr2myWb/luffulSAqiqT5DuACQC3VcoWsEr6Cr8ZM2NDEDTGzTnkgL9BqkngpTqf7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948734;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7HH+jItqerRRZcIn//qfIfKRE7n1zZInSJFY3yZMylY=;
	b=q2/5xsxDqLwY0FsNIDvdmJ+RiucAzIW3xxNPFICwUpwRYimBQrtVji0LPtSPmKb0k2mi
	 9RCnWXHZlTcjCo62K6CZ0IeDvWWqKAQ/1rKCrr/a2721Guft4Yz/UG+U6es4/6CWJ4E/T
	 s31dK+ToHbEMlLmgv8OyRsbnlF/KH3jPLWy8uxX2yX6jPerwcqemchDst8T5D+C+ZqeVZ
	 QCF7k31C31288YY6GjFhJDD60ClG4jVGnWbOh+svOaWrYAcF0TwZ8yEFPG0O122VRN6+Q
	 Xh3QMu/obX1UWjJ8SvHhSYa9O1BBNDq30HBVKJ4ze+JSHyDfzodnNO1H4WNzHi0y9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSKCq9nY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45652606A323;
	Sun, 29 Nov 2026 10:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSKCq9nY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6DC1F0089C;
	Sun, 29 Nov 2026 10:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948733;
	bh=7HH+jItqerRRZcIn//qfIfKRE7n1zZInSJFY3yZMylY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kSKCq9nYviJAgtG5Kopqa9VLpH/CjCIouARWN0OwLC1fMW2lQ5Aj9pMTTKPS43HkH
	 S24XLgIbyyQv018q9dYBwivUx71O3nIKSrsaWzFAltcjBEsPy/mFilNGTCTJqrd5aM
	 y8gFCCw5ULX6Bpv3LNr3uQFrOfGqiIHRwSxAzr+aYl7uX6MDUf8lMlVti9XB0VtR+m
	 tpnEIoGaaula7KPWk2JxbyHo6zf3jkfzXQYaWnN2HY9uzoizFU0el3SeMv3vrbZz1W
	 UmqW34FFgNBdFF0YLOOQzlV2Nz5XJMTYuOI59kKSmq+74DnOfa+/vl96ZkaJNeYFlt
	 uvgh9xpmubVxg==
Subject: Re: [PATCH net-next v5 08/14] selftests: dpll: add pin priority test
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, ivecera@redhat.com, jiri@nvidia.com,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, jani.nikula@intel.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Sun, 29 Nov 2026 10:38:52 +0000
Message-ID: <179594873230.3146.1439194847668718778@kernel.org>
In-Reply-To: <20261125090522.3777494-9-poros@redhat.com>
References: <20261125090522.3777494-9-poros@redhat.com>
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

- [Low] In `tools/testing/selftests/drivers/dpll/dpll_features.sh`,
  `test_pin_priority_get_set()` never checks that the starting priority…
- [Low] `test_pin_priority_get_set()` in
  `tools/testing/selftests/drivers/dpll/dpll_features.sh` reads the pin…

--

selftests: dpll: add pin priority test

This adds a test to dpll_features.sh that sets a new priority on a spare
input pin, reads it back and restores the original value. The
dpllsim_add_pin() helper gains an optional priority argument. The
standard and stress devices now configure priorities for their input
pins.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_features.sh b/tools/testing/selftests/drivers/dpll/dpll_features.sh
> index 61ebfd9e71892..34e6b28ee224c 100755
> --- a/tools/testing/selftests/drivers/dpll/dpll_features.sh
> +++ b/tools/testing/selftests/drivers/dpll/dpll_features.sh

[ ... ]

> @@ -130,6 +131,138 @@ pin_tune_spare()
>  	return 1
>  }
>  
> +test_pin_priority_get_set()
> +{

[ ... ]

> +	pin_tune_spare "DPLL pin priority set/get" || return
> +
> +	# A query that failed is not a pin without a priority.
> +	if ! before=$(dpll_pin_get_prio "$DPLL_DEV_ID" "$PIN_TUNE_ID"); then
> +		check_err 1 "pin $PIN_TUNE_ID query failed"
> +		log_test "DPLL pin priority set/get"
> +		return
> +	fi
> +	if [ -z "$before" ]; then
> +		dpll_log_test_skip_or_fail "DPLL pin priority set/get" \
> +		    "prio not reported"
> +		return
> +	fi

[Severity: Low]
On the device the script creates, should before also be compared with
the priority this patch configures?

This patch makes dpllsim_add_standard_pins() write prio 0 to gnss0 and
prio 1 to ext0. The dpllsim_setup_standard_device() comment documents
that layout, and Documentation/driver-api/dpllsim.rst says "Every live
transition starts from the configured values".

Here, though, the only check on before is that it is not empty. The
readback of target and the restore check that follow are both relative
to before.

Suppose dpllsim_pin_prio_store() stopped storing cfg_prio, or
dpllsim_pin_reset() in drivers/dpll/dpllsim/dpll.c stopped doing this:

	pin->prio = pin->cfg_prio;

ext0 would then report the simulator default (DPLLSIM_DEFAULT_PIN_PRIO,
128) instead of 1, and this test would still pass.

No other selftest under tools/testing/selftests/drivers/dpll/ compares
the reported prio with the layout either. As a result, nothing tests the
initial priority on its way from configfs to netlink.

[ ... ]

> +	# The selection may have taken the pin since pin_tune_spare
> +	# looked, as in the state test, and a priority that ranks lower
> +	# could make the device leave it for another input.
> +	case "$state" in
> +	disconnected|selectable)
> +		;;
> +	*)
> +		dpll_log_test_skip_or_fail "DPLL pin priority set/get" \
> +		    "the input pin is not spare any more"
> +		return
> +		;;
> +	esac

[Severity: Low]
Can this re-check see the case it describes on zl3073x in automatic
mode?

In AUTO mode, zl3073x reports SELECTABLE for every input whose priority
is not NONE, including the reference the channel is locked to. It never
reports CONNECTED in that mode:

drivers/dpll/zl3073x/dpll.c:zl3073x_dpll_input_pin_state_on_dpll_get() {
    ...
	case ZL_DPLL_MODE_REFSEL_MODE_AUTO:
		if (zl3073x_chan_ref_is_selectable(chan, ref))
			*state = DPLL_PIN_STATE_SELECTABLE;
		else
			*state = DPLL_PIN_STATE_DISCONNECTED;
		break;
    ...
}

The only place the live reference shows up is operstate. That is set to
DPLL_PIN_OPERSTATE_ACTIVE in zl3073x_dpll_ref_operstate_get().
pin_is_spare() checks operstate, but this re-check reads .state only.

Several netlink calls run between pin_tune_spare() and this point: the
prio query, the write-back of before, and the mode and state queries.
Suppose the channel switches to PIN_TUNE_ID in that window. The check
still passes, and the loop writes before + 1 or before + 2 to the live
reference.

Could that make the device switch to another qualified input until the
restore runs?

The state test's copy of this check limits it to ice in its comment
("ice reports it connected then"). This comment reads as if it applied
to any driver.

Would calling pin_tune_spare() again here, or also reading operstate,
close the gap on zl3073x?

> +	candidates=("$((before + 1))" "$((before + 2))")
> +	if [ "$mode" != automatic ] || [ "$state" = disconnected ]; then
> +		candidates+=("$((before - 1))" 1 7)
> +	fi

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125090522.3777494-1-poros%40redhat.com
