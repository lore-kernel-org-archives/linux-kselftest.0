Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861463;
	b=LcbonVpqguj8v9zZnRicpkhH0FAV8n5RfVvPucll0CGrbypFRfAVk5Dvt9kHv3v3Jwts
	 ta9vLNOMz463AjfXNyKegQ1wdzDeqgv/FaHk4+//fb6VWfDZoy45xYzobH2Wn8iTWKvbb
	 QuH/FNYpqANoGvIMHLIlXUkacwBK0Yrh71c+t+IK8TjCCJKZX31w+gLRgvCk7Q0AyuJ8W
	 4iItagXbEzR+OdYYqVhxrtefj8JIwxc+6/76g35TD49yFiv+SHesOuFOq+rIsWpzoZxPU
	 Yire9TCIw0N7GS0RabEPHXC+41v2Wqo6FwzDmrhyWB2arZeWaRG9BnWVqBa4CbakFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G4O7n5MS3VyIXAFPmbHC3E7EcuGcnP5GoiDq4tQoTd8=;
	b=4FPIFCtP1C7Jfsn/HdPSTIFU4Qbrf9VplsL9fnkGUiJrYj0so38pdDP33PBkRX318Qm2
	 pfpZY4LnQ/umaeOAulHhk8FWzQ8xvO0xApnk9D4tFBM+1je1lHBzlqnWWu9irtKKfWKfT
	 EWqYOdFmkBV7Gy/wWLLdCHCS3K8q3zOzFUQ0BnckoiDSWzzc9BW/qxCd3SXgLVbCJkhlL
	 0am5wHUERIHTa7VtefVFCBTgv8yXeU9ly8V/IsCTOfofNjO2vOIE6N0bmAjcBEWktVZVT
	 SJh603JjHjdB09satL7XMZTdvCj8ljN+qlMjk7UZx/RFqSHnKyXuThQsdIr0hjrYmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5aZ2UVk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF532606A334;
	Thu, 10 Dec 2026 00:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5aZ2UVk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900401F00936;
	Thu, 10 Dec 2026 00:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861463;
	bh=G4O7n5MS3VyIXAFPmbHC3E7EcuGcnP5GoiDq4tQoTd8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z5aZ2UVkdK6sTHTrVA/C+5btIWFUo4p2ggYnSJwtF8DLc4g321YxVp0VmkJtZ+Upf
	 N6ZUgi8d7j+i8U/gWjRjGM72WaK7jexX3pYFIFw7AiFavdl9IfMI0ETEDAeg9Bmg0E
	 qbhG9ZtS+4RcTjiemiZU5L28GUfhKhGgPMSgv5o9awGJ2+G88CiYrLrxvr4fAyWyb6
	 fN6G+nEkrvcSIYbm6a+9C7XE6q4e/C5F1MwniKeRhndKFAql4IEgXLTco7B8zbbXTR
	 s0ioZ3vac2L9Re3ytUoh5CQkpIm+YHd7Oh9LGyGUkqGBsRPMNFlrU5u/+kKeU9rEER
	 ZUnVrenmAmPsg==
Subject: Re: [PATCH net-next v7 10/14] selftests: dpll: add pin frequency test
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:11:02 +0000
Message-ID: <179686146207.3148.7786584475096319274@kernel.org>
In-Reply-To: <20261207120849.1074905-11-poros@redhat.com>
References: <20261207120849.1074905-11-poros@redhat.com>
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

- [Low] test_pin_frequency_set_get (dpll_features.sh:597-603) implements
  the commit message's claim that 'the pins of zl3073x are left alone…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the zl3073x
  driver reports a frequency set as successful when it programmed…

--

selftests: dpll: add pin frequency test

This adds test_pin_frequency_set_get() to dpll_features.sh. The test picks
a supported frequency other than the current one for a spare input pin,
sets it, reads it back and restores the original value. It skips pins of
zl3073x and of built-in drivers, and it adds a dpll_pin_set_frequency()
helper to dpll_lib.sh.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_features.sh b/tools/testing/selftests/drivers/dpll/dpll_features.sh
> index bbfbd6305fdb9..c2d6b5e9428d7 100755
> --- a/tools/testing/selftests/drivers/dpll/dpll_features.sh
> +++ b/tools/testing/selftests/drivers/dpll/dpll_features.sh

[ ... ]

> @@ -570,6 +571,177 @@ test_pin_state_transitions()
>  	log_test "DPLL pin state transitions"
>  }
>  
> +test_pin_frequency_set_get()
> +{

[ ... ]

> +	# zl3073x lists the current frequency of a reference whether or not
> +	# it can program it back, and reports the restore of one it cannot
> +	# as done, the pin would be left at the target with no way back.
> +	# Nothing in the dump tells such a pin beforehand, so the pins of
> +	# that driver are left alone, and those of a driver that is built
> +	# in, which reports the module name kernel and cannot be told from
> +	# it.
> +	case "$DPLL_MODULE_NAME" in
> +	zl3073x|kernel)
> +		log_test_skip "DPLL pin frequency set/get" \
> +		    "the driver may not restore the frequency"
> +		return
> +		;;
> +	esac

[Severity: Low]
Does this check look at the right module? DPLL_MODULE_NAME holds the
module of the DPLL device under test, which comes from
dpll_device_get_module "$DPLL_DEV_ID". The frequency set is not sent to
that device's driver, though. It goes to the ops of the pin's owner:

dpll_pin_freq_set()
    ref = dpll_pin_own_dpll_ref_first(pin);

drivers/dpll/dpll_core.c:dpll_pin_own_dpll_ref_first() {
	xa_for_each(&pin->dpll_refs, i, ref) {
		if (ref->dpll->module == pin->module &&
		    ref->dpll->clock_id == pin->clock_id)
			return ref;
	}
}

PIN_TUNE_ID can be any spare input listed under the tested device, and
that includes pins owned by another driver. ice already does this. It gets
the external DPLL's fwnode pins (zl3073x on E825) with
fwnode_dpll_pin_find() and registers them on its TSPLL and TXC DPLLs.

With such an ice device under test, DPLL_MODULE_NAME is "ice" and the
exclusion does not fire. The target and restore writes would then reach
zl3073x_dpll_input_pin_frequency_set(). The "kernel" case has the same
mismatch.

Right now an unrelated check hides this. ice_dpll_tspll_in_ops and
ice_dpll_txclk_ops have no prio_get, so pin_ranks_below_refs() returns 1
and the test skips before it writes anything. A cross-registered zl3073x
or built-in pin that does report a prio on the foreign device would still
be retuned.

The pin dump includes the pin's own module-name. Could the check use that
value, so it matches the commit message's statement that "The pins of
zl3073x are left alone altogether"?

> +	pin_tune_spare "DPLL pin frequency set/get" || return

[ ... ]

> +	# A refused restore is taken like in the state test, the deferred
> +	# one tries again. A driver may also report a restore as done
> +	# without doing it, as zl3073x does for a frequency it cannot
> +	# factorize back into a base and a multiplier, see above. The pin
> +	# is left at the target then, which the readback reports and the
> +	# interface cannot undo.

[Severity: Medium]
This isn't a bug introduced by this patch, but the zl3073x behaviour
described here looks like a driver regression. Should it be fixed in the
driver rather than worked around in the test?
zl3073x_dpll_input_pin_frequency_set() in drivers/dpll/zl3073x/dpll.c
drops the return value of zl3073x_ref_freq_set():

	/* Update frequency */
	zl3073x_ref_freq_set(&ref, frequency);

	/* Commit reference state */
	return zl3073x_ref_state_set(zldev, ref_id, &ref);

The kernel-doc of zl3073x_ref_freq_set() says "Return: 0 on success, <0
when frequency cannot be factorized". On failure it returns before it
touches freq_base and freq_mult. zl3073x_ref_state_set() then finds no
change in the state and returns 0. As a result, dpll_pin_freq_set()
reports success and sends a change notification for a frequency the
hardware never got.

This path is reachable because zl3073x_pin_props_get() lists the
probe-time current frequency without passing it through
zl3073x_pin_check_freq():

	if (curr_freq) {
		struct dpll_pin_frequency freq = DPLL_PIN_FREQUENCY(curr_freq);

		ranges[j++] = freq;
	}

As a result, dpll_pin_is_freq_supported() accepts a current frequency X
that cannot be factorized, for example one derived through an M/N ratio.
If the pin is set to a fwnode frequency Y and then back to X, the call
returns 0 but the pin stays at Y.

Would propagating the rc from zl3073x_ref_freq_set() avoid the need for
an unversioned skip that covers zl3073x and every built-in driver?

Also, with the early module-name skip above, zl3073x can only reach this
path through a pin cross-registered on another driver's device. Is the
zl3073x example in this comment still accurate?

> +	if ! dpll_pin_set_frequency "$PIN_TUNE_ID" "$before"; then
> +		reason=${DPLL_LAST_ERR%%$'\n'*}
> +		reason=${reason:+, $reason}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
